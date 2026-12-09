This code-repository only used to maintain/update the 'Generieke Functies documentatie'.

For **users**, a readable version of this documentation (or 'Implementation Guide') is published at: https://minvws.github.io/generiekefuncties-docs/



## Upcoming changes

Upcoming changes for this documentation are published (build) at: https://build.fhir.org/ig/minvws/generiekefuncties-docs/branches/<branch-name>

The build-logs of this build are published on https://chat.fhir.org/#narrow/stream/179297-committers.2Fnotification/topic/ig-build (could take 2-3 minutes after a commit to the repo)
In the ./build.log you can find the build log. Validation tests are in ./output/qa.html


## Local Docker builds

Run `make builder` to build the image (also after Dockerfile changes), then
`make ig` to build the guide. `make builder` downloads the latest IG Publisher
release; run it again to update the Publisher, or pin a version with
`make builder PUBLISHER_VERSION=3.0.10`. Docker only downloads the Publisher again
when the version changes. `ig.ini` uses the temporary template in `local-template/`
(see its README), which `make ig` mounts too. The container runs with your host UID/GID so that
generated output remains writable and deletable by your user. The image downloads
only the Publisher JAR to `/opt/ig-publisher/publisher.jar`, outside the IG working
directory (`/app`), and invokes Java directly. Publisher wrapper scripts and JARs
must not be stored in the IG directory.

For custom Docker invocations, including SUSHI-only checks, always pass
`--user "$(id -u):$(id -g)"` when mounting host directories. The image provides a
writable working directory and uses `/tmp` as its home directory for runtime caches.
Do not run the builder as root or use `sudo make ig`.

The image accepts additional Publisher arguments, for example `-publish <url>`,
after its image name in a custom Docker invocation. Override the entrypoint with
`--entrypoint sh` for SUSHI-only checks.

## Coverage areas

`input/fsh/coverage-areas.fsh` contains the coverage areas of this guide as one Bundle (`Bundle/coverage-areas`,
type `collection`) with Location resources for the Netherlands, its provinces and all PC4 postal-code areas,
linked via `partOf` (not examples). HealthcareService examples refer to them by identifier. The file is generated from CBS open data by
`publication/coverage-areas/generate.py`; do not edit it manually. To add new PC4 areas, regenerate it with
the latest CBS Gebiedsindelingen GeoPackage and CBS PC4 dataset (https://download.cbs.nl/postcode/):

```sh
python3 publication/coverage-areas/generate.py --gebiedsindelingen temp-docs/cbsgebiedsindelingen2026.gpkg \
  --pc4 https://download.cbs.nl/postcode/2026-cbs_pc4_2025_v1.zip
```

Each area has an identifier with system `https://www.cbs.nl/postcode` and a value such as `NL`, `PV-Gelderland`
or `PC4-1013`. Location ids are derived from the CBS codes, so existing areas keep their ids. The script lists added and
removed areas and warns when another FSH file still references a removed area.

With `--boundaries`, the script also adds each area's simplified boundary as GeoJSON (location-boundary-geojson
extension; about 8 MB more FSH). This requires shapely and pyproj, for example in a throwaway container:

```sh
docker run --rm --user "$(id -u):$(id -g)" -e HOME=/tmp -v "$PWD":/repo -w /repo python:3.12-slim \
  sh -c 'pip install -q --target /tmp/pylib shapely pyproj && PYTHONPATH=/tmp/pylib python3 \
  publication/coverage-areas/generate.py --boundaries --gebiedsindelingen temp-docs/cbsgebiedsindelingen2026.gpkg \
  --pc4 https://download.cbs.nl/postcode/2026-cbs_pc4_2025_v1.zip'
```

## Releasing a version

CI builds (GitHub Pages, build.fhir.org) are marked `"notForPublication": true` in their `package.tgz` and must not be used as a published package. A publishable package is built by the release workflow (`.github/workflows/build_deploy_release.yml`), which runs the IG Publisher with `-publish https://fhir.generiekefuncties.nl/<version>`.

To release version `X.Y.Z`:
1. Set `version: X.Y.Z` (and `releaseLabel`) in `sushi-config.yaml`.
2. Update `publication-request.json`: `version`, `path` (`https://fhir.generiekefuncties.nl/X.Y.Z`), `status`, `desc`, and `first` (`true` only for the first publication). Check the 'Publication Request' section in `output/qa.html`.
3. Add an entry for `X.Y.Z` to `publication/package-list.json` (and remove `current: true` from the previous release entry). Keep `desc` concise; the generated `history.html` links each entry to that version's `en/release-notes.html` for details. Update `input/pagecontent/release-notes.md` with the full changes. Do not link IG pages to published versions under `https://fhir.generiekefuncties.nl/<version>/`: the IG Publisher looks for these in the current build and reports them as broken. Link to `https://fhir.generiekefuncties.nl/history.html` instead; the Publisher accepts that URL.
4. Create a GitHub release with tag `X.Y.Z`. The workflow fails if the tag, `sushi-config.yaml`, `publication-request.json` and `publication/package-list.json` don't match, or if the package is still marked `notForPublication`.
5. The workflow attaches `fhir-ig.zip` to the release and then triggers the deployment: it sends a POST request to `https://fhir.generiekefuncties.nl/_deploy` with the version, the download URL of the release zip and the current Unix time, signed with an HMAC-SHA256 signature (`X-Signature-256` header) using a repository secret. The deploy service on the server downloads the zip and extracts it in the web root. The zip contains `X.Y.Z/`, a publication history generated from `package-list.json`, `vct/` and an Apache `.htaccess` redirecting unversioned paths to the release. The canonical ImplementationGuide URL redirects to the release's `en/index.html`. The web server must allow `.htaccess` overrides and have `mod_rewrite` enabled, and previously deployed version directories must be preserved. Verify the history page and redirects after deployment. To rebuild the zip of an existing release without deploying it, run the workflow manually with `deploy` unchecked.
6. Add the package to the [MinVWS package feed](https://code.overheid.nl/MinVWS/fhir-package-feed) and update the edition in the [FHIR IG registry](https://github.com/FHIR/ig-registry).

### SD-JWT VC Type Metadata

The Type Metadata of an SD-JWT VC type `https://fhir.generiekefuncties.nl/vct/<name>.json` is in `publication/vct/<name>.json`. The release workflow checks that its `vct` equals that URL and adds it to the release zip as `vct/<name>.json`. The `.json` extension makes the web server send the required `Content-Type: application/json`.


# Generating FSH-FHIR-resources on your desktop

If you want to generate FSH FHIR-resources based on Simplifier-FHIR-profiles (like the Dutch 'nl-core' profiles) on your local desktop, you have to [install Dotnet & Firely Terminal](https://docs.fire.ly/projects/Firely-Terminal/getting_started/InstallingFirelyTerminal.html):
```
sudo apt-get install -y dotnet-sdk-8.0
echo 'export PATH=$PATH:~/.dotnet/tools' >> ~/.bashrc
echo "-----reload bash configuration file"
source ~/.bashrc
```
create a snapshot of the Dutch profiles using 
```
fhir install nictiz.fhir.nl.r4.nl-core 0.12.0-beta.1
```

[Install NodeJS & Sushi](https://fshschool.org/docs/sushi/installation/) to generate FHIR-resource from FSH-files (it will need the snapshots you've just created):
```
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash - &&\
sudo apt-get install -y nodejs
sudo npm install -g npm@latest 
sudo npm install -g fsh-sushi
```
now you should be able to generate fhir resources from fsh-files using
```
sushi .
```