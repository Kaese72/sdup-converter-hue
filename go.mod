module github.com/Kaese72/sdup-converter-hue

// Go version: keep in sync with the golang builder image in Dockerfile and
// setup-go in .github/workflows/image-build-and-publish.yml.
go 1.26.0

require (
	// device-store provides the ingest models (ingestmodels) this adapter
	// pushes. After changing them in device-store: tag a release there, then
	// bump it here and in the other sdup-converter-* adapters. Bumping can
	// raise the go directive above (see device-store's go.mod).
	github.com/Kaese72/device-store v0.0.70
	github.com/Kaese72/huemie-lib v0.0.12
	github.com/Kaese72/sdup-lib v0.0.23
	github.com/mitchellh/mapstructure v1.5.0
	github.com/openhue/openhue-go v0.4.0
	github.com/spf13/viper v1.21.0
)

require (
	github.com/apapsch/go-jsonmerge/v2 v2.0.0 // indirect
	github.com/cenkalti/backoff v2.2.1+incompatible // indirect
	github.com/danielgtaylor/huma/v2 v2.34.1 // indirect
	github.com/fsnotify/fsnotify v1.9.0 // indirect
	github.com/go-viper/mapstructure/v2 v2.5.0 // indirect
	github.com/google/uuid v1.6.0 // indirect
	github.com/gorilla/mux v1.8.1 // indirect
	github.com/grandcat/zeroconf v1.0.0 // indirect
	github.com/miekg/dns v1.1.65 // indirect
	github.com/oapi-codegen/runtime v1.6.0 // indirect
	github.com/pelletier/go-toml/v2 v2.2.4 // indirect
	github.com/pkg/errors v0.9.1 // indirect
	github.com/rogpeppe/go-internal v1.14.1 // indirect
	github.com/sagikazarmark/locafero v0.11.0 // indirect
	github.com/sourcegraph/conc v0.3.1-0.20240121214520-5f936abd7ae8 // indirect
	github.com/spf13/afero v1.15.0 // indirect
	github.com/spf13/cast v1.10.0 // indirect
	github.com/spf13/pflag v1.0.10 // indirect
	github.com/stretchr/objx v0.5.3 // indirect
	github.com/stretchr/testify v1.12.1 // indirect
	github.com/subosito/gotenv v1.6.0 // indirect
	go.yaml.in/yaml/v3 v3.0.5 // indirect
	golang.org/x/mod v0.41.0 // indirect
	golang.org/x/net v0.61.0 // indirect
	golang.org/x/sync v0.24.0 // indirect
	golang.org/x/sys v0.49.0 // indirect
	golang.org/x/text v0.43.0 // indirect
	golang.org/x/tools v0.51.0 // indirect
	gopkg.in/check.v1 v1.0.0-20201130134442-10cb98267c6c // indirect
	gopkg.in/yaml.v3 v3.0.1 // indirect
)

// replace github.com/Kaese72/sdup-lib => ../sdup-lib

// replace github.com/Kaese72/huemie-lib => ../huemie-lib
