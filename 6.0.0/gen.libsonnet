{
  containerSecurityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      withDrop(drop): { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    seccompProfile: {
      // Default: `"RuntimeDefault"`
      withType(type): { containerSecurityContext+: { seccompProfile+: { type: type } } },
    },
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { containerSecurityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { containerSecurityContext+: { capabilities+: capabilities } },
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    withSeccompProfile(seccompProfile): { containerSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { containerSecurityContext+: { seccompProfile+: seccompProfile } },
  },
  global: {
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // To help compatibility with other charts which use global.imagePullSecrets. Allow either an array of {name: pullSecret} maps (k8s-style), or an array of strings (more common helm-style). or
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // To help compatibility with other charts which use global.imagePullSecrets. Allow either an array of {name: pullSecret} maps (k8s-style), or an array of strings (more common helm-style). or
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Allow parent charts to override registry hostname
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
  },
  // Mount the node's proc file system (/proc) at /host/proc in the container
  hostProcFsMount: {
    // Possible values are None, HostToContainer, and Bidirectional
    //
    // Default: `""`
    withMountPropagation(mountPropagation): { hostProcFsMount+: { mountPropagation: mountPropagation } },
  },
  // Mount the node's root file system (/) at /host/root in the container
  hostRootFsMount: {
    // Default: `true`
    withEnabled(enabled): { hostRootFsMount+: { enabled: enabled } },
    // Defines how new mounts in existing mounts on the node or in the container are propagated to the container or node, respectively. Possible values are None, HostToContainer, and Bidirectional. If this field is omitted, then None is used. More information on: https://kubernetes.io/docs/concepts/storage/volumes/#mount-propagation
    //
    // Default: `"HostToContainer"`
    withMountPropagation(mountPropagation): { hostRootFsMount+: { mountPropagation: mountPropagation } },
  },
  // Mount the node's sys file system (/sys) at /host/sys in the container
  hostSysFsMount: {
    // Possible values are None, HostToContainer, and Bidirectional
    //
    // Default: `""`
    withMountPropagation(mountPropagation): { hostSysFsMount+: { mountPropagation: mountPropagation } },
  },
  image: {
    // Default: `""`
    withDigest(digest): { image+: { digest: digest } },
    // Use the distroless image variant.
    //
    // Default: `false`
    withDistroless(distroless): { image+: { distroless: distroless } },
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Default: `"quay.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // Default: `"prometheus/node-exporter"`
    withRepository(repository): { image+: { repository: repository } },
    // Overrides the image tag whose default is {{ printf "v%s" .Chart.AppVersion }}
    //
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  // Configure kube-rbac-proxy. When enabled, creates a kube-rbac-proxy to protect the node-exporter http endpoint. The requests are served through the same service but requests are HTTPS.
  kubeRBACProxy: {
    // Specify security settings for a Container Allows overrides and additional options compared to (Pod) securityContext
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { kubeRBACProxy+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { kubeRBACProxy+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { kubeRBACProxy+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { kubeRBACProxy+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { kubeRBACProxy+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { kubeRBACProxy+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { kubeRBACProxy+: { containerSecurityContext+: { capabilities+: capabilities } } },
      withSeccompProfile(seccompProfile): { kubeRBACProxy+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { kubeRBACProxy+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    image: {
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { kubeRBACProxy+: { image+: { pullPolicy: pullPolicy } } },
      // Default: `"quay.io"`
      withRegistry(registry): { kubeRBACProxy+: { image+: { registry: registry } } },
      // Default: `"brancz/kube-rbac-proxy"`
      withRepository(repository): { kubeRBACProxy+: { image+: { repository: repository } } },
      // Default: `""`
      withSha(sha): { kubeRBACProxy+: { image+: { sha: sha } } },
      // Default: `"v0.23.1"`
      withTag(tag): { kubeRBACProxy+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { kubeRBACProxy+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { kubeRBACProxy+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // tls enables using TLS resources from a volume on secret referred to in tlsSecret below. When enabling tlsClientAuth, client CA certificate must be set in tlsSecret.caItem. Ref. https://github.com/brancz/kube-rbac-proxy/issues/187
    tls: {
      // Default: `false`
      withEnabled(enabled): { kubeRBACProxy+: { tls+: { enabled: enabled } } },
      // Default: `false`
      withTlsClientAuth(tlsClientAuth): { kubeRBACProxy+: { tls+: { tlsClientAuth: tlsClientAuth } } },
    },
    // Specify security settings for a Container Allows overrides and additional options compared to (Pod) securityContext
    withContainerSecurityContext(containerSecurityContext): { kubeRBACProxy+: { containerSecurityContext: containerSecurityContext } },
    // Specify security settings for a Container Allows overrides and additional options compared to (Pod) securityContext
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { kubeRBACProxy+: { containerSecurityContext+: containerSecurityContext } },
    // Configure a hostPort. If true, hostPort will be enabled in the container and set to service.port.
    //
    // Default: `false`
    withEnableHostPort(enableHostPort): { kubeRBACProxy+: { enableHostPort: enableHostPort } },
    // Configure a hostPort. If true, hostPort will be enabled in the container and set to proxyEndpointsPort.
    //
    // Default: `false`
    withEnableProxyEndpointsHostPort(enableProxyEndpointsHostPort): { kubeRBACProxy+: { enableProxyEndpointsHostPort: enableProxyEndpointsHostPort } },
    // Default: `false`
    withEnabled(enabled): { kubeRBACProxy+: { enabled: enabled } },
    // Set environment variables as name/value pairs
    withEnv(env): { kubeRBACProxy+: { env: env } },
    // Set environment variables as name/value pairs
    //
    // **Note:** This function merges passed data with existing values
    withEnvMixin(env): { kubeRBACProxy+: { env+: env } },
    // List of additional cli arguments to configure kube-rbac-proxy for example: --tls-cipher-suites, --log-file, etc. all the possible args can be found here: https://github.com/brancz/kube-rbac-proxy#usage
    withExtraArgs(extraArgs): { kubeRBACProxy+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // List of additional cli arguments to configure kube-rbac-proxy for example: --tls-cipher-suites, --log-file, etc. all the possible args can be found here: https://github.com/brancz/kube-rbac-proxy#usage
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { kubeRBACProxy+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional volume mounts in the kube-rbac-proxy container See extraVolumes below
    withExtraVolumeMounts(extraVolumeMounts): { kubeRBACProxy+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volume mounts in the kube-rbac-proxy container See extraVolumes below
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { kubeRBACProxy+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withImage(image): { kubeRBACProxy+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { kubeRBACProxy+: { image+: image } },
    // Host/interface prefix for --secure-listen-address (for example ":" or "$(POD_IP):")
    //
    // Default: `":"`
    withListenHost(listenHost): { kubeRBACProxy+: { listenHost: listenHost } },
    // Specify the port used for the Node exporter container (upstream port)
    //
    // Default: `8100`
    withPort(port): { kubeRBACProxy+: { port: port } },
    // Specify the name of the container port
    //
    // Default: `"http"`
    withPortName(portName): { kubeRBACProxy+: { portName: portName } },
    // Configure Proxy Endpoints Port This is the port being probed for readiness
    //
    // Default: `8888`
    withProxyEndpointsPort(proxyEndpointsPort): { kubeRBACProxy+: { proxyEndpointsPort: proxyEndpointsPort } },
    withResources(resources): { kubeRBACProxy+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { kubeRBACProxy+: { resources+: resources } },
    // tls enables using TLS resources from a volume on secret referred to in tlsSecret below. When enabling tlsClientAuth, client CA certificate must be set in tlsSecret.caItem. Ref. https://github.com/brancz/kube-rbac-proxy/issues/187
    withTls(tls): { kubeRBACProxy+: { tls: tls } },
    // tls enables using TLS resources from a volume on secret referred to in tlsSecret below. When enabling tlsClientAuth, client CA certificate must be set in tlsSecret.caItem. Ref. https://github.com/brancz/kube-rbac-proxy/issues/187
    //
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { kubeRBACProxy+: { tls+: tls } },
  },
  livenessProbe: {
    httpGet: {
      // Transforms each element using the function f.
      mapHttpHeaders(f): { livenessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
      withHttpHeaders(httpHeaders): { livenessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // **Note:** This function appends passed data to existing values
      withHttpHeadersMixin(httpHeaders): { livenessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // Default: `"http"`
      withScheme(scheme): { livenessProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Default: `3`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { livenessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { livenessProbe+: { httpGet+: httpGet } },
    // Default: `0`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapConfigmaps(f): { configmaps: std.map(f, super.configmaps) },
  // Transforms each element using the function f.
  mapDefaultArgs(f): { defaultArgs: std.map(f, super.defaultArgs) },
  // Transforms each element using the function f.
  mapEndpoints(f): { endpoints: std.map(f, super.endpoints) },
  // Transforms each element using the function f.
  mapExtraArgs(f): { extraArgs: std.map(f, super.extraArgs) },
  // Transforms each element using the function f.
  mapExtraHostVolumeMounts(f): { extraHostVolumeMounts: std.map(f, super.extraHostVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraInitContainers(f): { extraInitContainers: std.map(f, super.extraInitContainers) },
  // Transforms each element using the function f.
  mapExtraManifests(f): { extraManifests: std.map(f, super.extraManifests) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapSecrets(f): { secrets: std.map(f, super.secrets) },
  // Transforms each element using the function f.
  mapSidecarHostVolumeMounts(f): { sidecarHostVolumeMounts: std.map(f, super.sidecarHostVolumeMounts) },
  // Transforms each element using the function f.
  mapSidecarVolumeMount(f): { sidecarVolumeMount: std.map(f, super.sidecarVolumeMount) },
  // Transforms each element using the function f.
  mapSidecars(f): { sidecars: std.map(f, super.sidecars) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Set a NetworkPolicy with: ingress only on service.port or custom policy no egress permitted
  networkPolicy: {
    // Default: `false`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
  },
  nodeSelector: {
    // Default: `"linux"`
    withKubernetesIoOs(kubernetesIoOs): { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } },
  },
  permissionInitContainer: {
    fixes: {
      // Fixes /sys/devices/virtual/powercap/*/energy_uj Collector enabled by default
      //
      // Default: `false`
      withRapl(rapl): { permissionInitContainer+: { fixes+: { rapl: rapl } } },
      // Fixes /proc/slabinfo Collector disabled by default
      //
      // Default: `false`
      withSlabinfo(slabinfo): { permissionInitContainer+: { fixes+: { slabinfo: slabinfo } } },
    },
    image: {
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { permissionInitContainer+: { image+: { pullPolicy: pullPolicy } } },
      // Default: `"quay.io"`
      withRegistry(registry): { permissionInitContainer+: { image+: { registry: registry } } },
      // Default: `"prometheus/busybox"`
      withRepository(repository): { permissionInitContainer+: { image+: { repository: repository } } },
      // Default: `""`
      withSha(sha): { permissionInitContainer+: { image+: { sha: sha } } },
      // Default: `"latest"`
      withTag(tag): { permissionInitContainer+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraCommands(f): { permissionInitContainer+: { extraCommands: std.map(f, super.extraCommands) } },
    securityContext: {
      // Default: `0`
      withRunAsGroup(runAsGroup): { permissionInitContainer+: { securityContext+: { runAsGroup: runAsGroup } } },
      // Default: `false`
      withRunAsNonRoot(runAsNonRoot): { permissionInitContainer+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `0`
      withRunAsUser(runAsUser): { permissionInitContainer+: { securityContext+: { runAsUser: runAsUser } } },
    },
    withExtraCommands(extraCommands): { permissionInitContainer+: { extraCommands: if std.isArray(v=extraCommands) then extraCommands else [extraCommands] } },
    // **Note:** This function appends passed data to existing values
    withExtraCommandsMixin(extraCommands): { permissionInitContainer+: { extraCommands+: if std.isArray(v=extraCommands) then extraCommands else [extraCommands] } },
    withFixes(fixes): { permissionInitContainer+: { fixes: fixes } },
    // **Note:** This function merges passed data with existing values
    withFixesMixin(fixes): { permissionInitContainer+: { fixes+: fixes } },
    withImage(image): { permissionInitContainer+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { permissionInitContainer+: { image+: image } },
    withSecurityContext(securityContext): { permissionInitContainer+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { permissionInitContainer+: { securityContext+: securityContext } },
  },
  // Annotations to be added to node exporter pods
  podAnnotations: {
    // Fix for very slow GKE cluster upgrades
    //
    // Default: `"true"`
    withClusterAutoscalerKubernetesIoSafeToEvict(clusterAutoscalerKubernetesIoSafeToEvict): { podAnnotations+: { 'cluster-autoscaler.kubernetes.io/safe-to-evict': clusterAutoscalerKubernetesIoSafeToEvict } },
  },
  prometheus: {
    monitor: {
      attachMetadata: {
        // Default: `false`
        withNode(node): { prometheus+: { monitor+: { attachMetadata+: { node: node } } } },
      },
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { prometheus+: { monitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapPodTargetLabels(f): { prometheus+: { monitor+: { podTargetLabels: std.map(f, super.podTargetLabels) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { prometheus+: { monitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Transforms each element using the function f.
      mapTargetLabels(f): { prometheus+: { monitor+: { targetLabels: std.map(f, super.targetLabels) } } },
      withAdditionalLabels(additionalLabels): { prometheus+: { monitor+: { additionalLabels: additionalLabels } } },
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { prometheus+: { monitor+: { additionalLabels+: additionalLabels } } },
      // prometheus.monitor.apiVersion ApiVersion for the serviceMonitor Resource(defaults to "monitoring.coreos.com/v1")
      //
      // Default: `""`
      withApiVersion(apiVersion): { prometheus+: { monitor+: { apiVersion: apiVersion } } },
      withAttachMetadata(attachMetadata): { prometheus+: { monitor+: { attachMetadata: attachMetadata } } },
      // **Note:** This function merges passed data with existing values
      withAttachMetadataMixin(attachMetadata): { prometheus+: { monitor+: { attachMetadata+: attachMetadata } } },
      withBasicAuth(basicAuth): { prometheus+: { monitor+: { basicAuth: basicAuth } } },
      // **Note:** This function merges passed data with existing values
      withBasicAuthMixin(basicAuth): { prometheus+: { monitor+: { basicAuth+: basicAuth } } },
      withBearerTokenFile(bearerTokenFile): { prometheus+: { monitor+: { bearerTokenFile: bearerTokenFile } } },
      // Default: `false`
      withEnabled(enabled): { prometheus+: { monitor+: { enabled: enabled } } },
      // Default: `""`
      withInterval(interval): { prometheus+: { monitor+: { interval: interval } } },
      // Default: `""`
      withJobLabel(jobLabel): { prometheus+: { monitor+: { jobLabel: jobLabel } } },
      // Default: `0`
      withLabelLimit(labelLimit): { prometheus+: { monitor+: { labelLimit: labelLimit } } },
      // Default: `0`
      withLabelNameLengthLimit(labelNameLengthLimit): { prometheus+: { monitor+: { labelNameLengthLimit: labelNameLengthLimit } } },
      // Default: `0`
      withLabelValueLengthLimit(labelValueLengthLimit): { prometheus+: { monitor+: { labelValueLengthLimit: labelValueLengthLimit } } },
      withMetricRelabelings(metricRelabelings): { prometheus+: { monitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { prometheus+: { monitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Default: `""`
      withNamespace(namespace): { prometheus+: { monitor+: { namespace: namespace } } },
      // List of pod labels to add to node exporter metrics https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api-reference/api.md#servicemonitor
      withPodTargetLabels(podTargetLabels): { prometheus+: { monitor+: { podTargetLabels: if std.isArray(v=podTargetLabels) then podTargetLabels else [podTargetLabels] } } },
      // List of pod labels to add to node exporter metrics https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api-reference/api.md#servicemonitor
      //
      // **Note:** This function appends passed data to existing values
      withPodTargetLabelsMixin(podTargetLabels): { prometheus+: { monitor+: { podTargetLabels+: if std.isArray(v=podTargetLabels) then podTargetLabels else [podTargetLabels] } } },
      // Default: `""`
      withProxyUrl(proxyUrl): { prometheus+: { monitor+: { proxyUrl: proxyUrl } } },
      withRelabelings(relabelings): { prometheus+: { monitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { prometheus+: { monitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Default: `0`
      withSampleLimit(sampleLimit): { prometheus+: { monitor+: { sampleLimit: sampleLimit } } },
      // Default: `"http"`
      withScheme(scheme): { prometheus+: { monitor+: { scheme: scheme } } },
      // Default: `"10s"`
      withScrapeTimeout(scrapeTimeout): { prometheus+: { monitor+: { scrapeTimeout: scrapeTimeout } } },
      withSelectorOverride(selectorOverride): { prometheus+: { monitor+: { selectorOverride: selectorOverride } } },
      // **Note:** This function merges passed data with existing values
      withSelectorOverrideMixin(selectorOverride): { prometheus+: { monitor+: { selectorOverride+: selectorOverride } } },
      // List of target labels to add to node exporter metrics https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api-reference/api.md#servicemonitor
      withTargetLabels(targetLabels): { prometheus+: { monitor+: { targetLabels: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } } },
      // List of target labels to add to node exporter metrics https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api-reference/api.md#servicemonitor
      //
      // **Note:** This function appends passed data to existing values
      withTargetLabelsMixin(targetLabels): { prometheus+: { monitor+: { targetLabels+: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } } },
      // Default: `0`
      withTargetLimit(targetLimit): { prometheus+: { monitor+: { targetLimit: targetLimit } } },
      withTlsConfig(tlsConfig): { prometheus+: { monitor+: { tlsConfig: tlsConfig } } },
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { prometheus+: { monitor+: { tlsConfig+: tlsConfig } } },
    },
    // PodMonitor defines monitoring for a set of pods. ref. https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api-reference/api.md#podmonitor Using a PodMonitor may be preferred in some environments where there is very large number of Node Exporter endpoints (1000+) behind a single service. The PodMonitor is disabled by default. When switching from ServiceMonitor to PodMonitor, the time series resulting from the configuration through PodMonitor may have different labels. For instance, there will not be the service label any longer which might affect PromQL queries selecting that label.
    podMonitor: {
      // Attach node metadata to discovered targets. Requires Prometheus v2.35.0 and above.
      attachMetadata: {
        // Default: `false`
        withNode(node): { prometheus+: { podMonitor+: { attachMetadata+: { node: node } } } },
      },
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { prometheus+: { podMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapPodTargetLabels(f): { prometheus+: { podMonitor+: { podTargetLabels: std.map(f, super.podTargetLabels) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { prometheus+: { podMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Additional labels, e.g. setting a label for pod monitor selector as set in prometheus
      withAdditionalLabels(additionalLabels): { prometheus+: { podMonitor+: { additionalLabels: additionalLabels } } },
      // Additional labels, e.g. setting a label for pod monitor selector as set in prometheus
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { prometheus+: { podMonitor+: { additionalLabels+: additionalLabels } } },
      // apiVersion defaults to monitoring.coreos.com/v1.
      //
      // Default: `""`
      withApiVersion(apiVersion): { prometheus+: { podMonitor+: { apiVersion: apiVersion } } },
      // Attach node metadata to discovered targets. Requires Prometheus v2.35.0 and above.
      withAttachMetadata(attachMetadata): { prometheus+: { podMonitor+: { attachMetadata: attachMetadata } } },
      // Attach node metadata to discovered targets. Requires Prometheus v2.35.0 and above.
      //
      // **Note:** This function merges passed data with existing values
      withAttachMetadataMixin(attachMetadata): { prometheus+: { podMonitor+: { attachMetadata+: attachMetadata } } },
      // Authorization section for this endpoint. https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api-reference/api.md#safeauthorization
      withAuthorization(authorization): { prometheus+: { podMonitor+: { authorization: authorization } } },
      // Authorization section for this endpoint. https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api-reference/api.md#safeauthorization
      //
      // **Note:** This function merges passed data with existing values
      withAuthorizationMixin(authorization): { prometheus+: { podMonitor+: { authorization+: authorization } } },
      // BasicAuth allow an endpoint to authenticate over basic authentication. More info: https://prometheus.io/docs/operating/configuration/#endpoint
      withBasicAuth(basicAuth): { prometheus+: { podMonitor+: { basicAuth: basicAuth } } },
      // BasicAuth allow an endpoint to authenticate over basic authentication. More info: https://prometheus.io/docs/operating/configuration/#endpoint
      //
      // **Note:** This function merges passed data with existing values
      withBasicAuthMixin(basicAuth): { prometheus+: { podMonitor+: { basicAuth+: basicAuth } } },
      // Secret to mount to read bearer token for scraping targets. The secret needs to be in the same namespace as the pod monitor and accessible by the Prometheus Operator. https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#secretkeyselector-v1-core
      withBearerTokenSecret(bearerTokenSecret): { prometheus+: { podMonitor+: { bearerTokenSecret: bearerTokenSecret } } },
      // Secret to mount to read bearer token for scraping targets. The secret needs to be in the same namespace as the pod monitor and accessible by the Prometheus Operator. https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#secretkeyselector-v1-core
      //
      // **Note:** This function merges passed data with existing values
      withBearerTokenSecretMixin(bearerTokenSecret): { prometheus+: { podMonitor+: { bearerTokenSecret+: bearerTokenSecret } } },
      // Whether to enable HTTP2. Default false.
      //
      // Default: `""`
      withEnableHttp2(enableHttp2): { prometheus+: { podMonitor+: { enableHttp2: enableHttp2 } } },
      // Default: `false`
      withEnabled(enabled): { prometheus+: { podMonitor+: { enabled: enabled } } },
      // Drop pods that are not running. (Failed, Succeeded). Enabled by default. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/#pod-phase
      //
      // Default: `""`
      withFilterRunning(filterRunning): { prometheus+: { podMonitor+: { filterRunning: filterRunning } } },
      // FollowRedirects configures whether scrape requests follow HTTP 3xx redirects. Default false.
      //
      // Default: `""`
      withFollowRedirects(followRedirects): { prometheus+: { podMonitor+: { followRedirects: followRedirects } } },
      // HonorLabels chooses the metric's labels on collisions with target labels.
      //
      // Default: `true`
      withHonorLabels(honorLabels): { prometheus+: { podMonitor+: { honorLabels: honorLabels } } },
      // HonorTimestamps controls whether Prometheus respects the timestamps present in scraped data.
      //
      // Default: `true`
      withHonorTimestamps(honorTimestamps): { prometheus+: { podMonitor+: { honorTimestamps: honorTimestamps } } },
      // Interval at which endpoints should be scraped. If not specified Prometheus' global scrape interval is used.
      //
      // Default: `""`
      withInterval(interval): { prometheus+: { podMonitor+: { interval: interval } } },
      // The label to use to retrieve the job name from. Defaults to label app.kubernetes.io/name.
      //
      // Default: `""`
      withJobLabel(jobLabel): { prometheus+: { podMonitor+: { jobLabel: jobLabel } } },
      // Per-scrape limit on number of labels that will be accepted for a sample. Only valid in Prometheus versions 2.27.0 and newer.
      //
      // Default: `0`
      withLabelLimit(labelLimit): { prometheus+: { podMonitor+: { labelLimit: labelLimit } } },
      // Per-scrape limit on length of labels name that will be accepted for a sample. Only valid in Prometheus versions 2.27.0 and newer.
      //
      // Default: `0`
      withLabelNameLengthLimit(labelNameLengthLimit): { prometheus+: { podMonitor+: { labelNameLengthLimit: labelNameLengthLimit } } },
      // Per-scrape limit on length of labels value that will be accepted for a sample. Only valid in Prometheus versions 2.27.0 and newer.
      //
      // Default: `0`
      withLabelValueLengthLimit(labelValueLengthLimit): { prometheus+: { podMonitor+: { labelValueLengthLimit: labelValueLengthLimit } } },
      // MetricRelabelConfigs to apply to samples before ingestion.
      withMetricRelabelings(metricRelabelings): { prometheus+: { podMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // MetricRelabelConfigs to apply to samples before ingestion.
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { prometheus+: { podMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Namespace in which to deploy the pod monitor. Defaults to the release namespace.
      //
      // Default: `""`
      withNamespace(namespace): { prometheus+: { podMonitor+: { namespace: namespace } } },
      // OAuth2 for the URL. Only valid in Prometheus versions 2.27.0 and newer. https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api-reference/api.md#oauth2
      withOauth2(oauth2): { prometheus+: { podMonitor+: { oauth2: oauth2 } } },
      // OAuth2 for the URL. Only valid in Prometheus versions 2.27.0 and newer. https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api-reference/api.md#oauth2
      //
      // **Note:** This function merges passed data with existing values
      withOauth2Mixin(oauth2): { prometheus+: { podMonitor+: { oauth2+: oauth2 } } },
      // Optional HTTP URL parameters
      withParams(params): { prometheus+: { podMonitor+: { params: params } } },
      // Optional HTTP URL parameters
      //
      // **Note:** This function merges passed data with existing values
      withParamsMixin(params): { prometheus+: { podMonitor+: { params+: params } } },
      // Path to scrape metrics at.
      //
      // Default: `"/metrics"`
      withPath(path): { prometheus+: { podMonitor+: { path: path } } },
      // PodTargetLabels transfers labels of the Kubernetes Pod onto the target.
      withPodTargetLabels(podTargetLabels): { prometheus+: { podMonitor+: { podTargetLabels: if std.isArray(v=podTargetLabels) then podTargetLabels else [podTargetLabels] } } },
      // PodTargetLabels transfers labels of the Kubernetes Pod onto the target.
      //
      // **Note:** This function appends passed data to existing values
      withPodTargetLabelsMixin(podTargetLabels): { prometheus+: { podMonitor+: { podTargetLabels+: if std.isArray(v=podTargetLabels) then podTargetLabels else [podTargetLabels] } } },
      // ProxyURL eg http://proxyserver:2195. Directs scrapes through proxy to this endpoint.
      //
      // Default: `""`
      withProxyUrl(proxyUrl): { prometheus+: { podMonitor+: { proxyUrl: proxyUrl } } },
      // RelabelConfigs to apply to samples before scraping. Prometheus Operator automatically adds relabelings for a few standard Kubernetes fields. The original scrape job's name is available via the __tmp_prometheus_job_name label. More info: https://prometheus.io/docs/prometheus/latest/configuration/configuration/#relabel_config
      withRelabelings(relabelings): { prometheus+: { podMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // RelabelConfigs to apply to samples before scraping. Prometheus Operator automatically adds relabelings for a few standard Kubernetes fields. The original scrape job's name is available via the __tmp_prometheus_job_name label. More info: https://prometheus.io/docs/prometheus/latest/configuration/configuration/#relabel_config
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { prometheus+: { podMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // SampleLimit defines per-scrape limit on number of scraped samples that will be accepted.
      //
      // Default: `0`
      withSampleLimit(sampleLimit): { prometheus+: { podMonitor+: { sampleLimit: sampleLimit } } },
      // Scheme/protocol to use for scraping.
      //
      // Default: `"http"`
      withScheme(scheme): { prometheus+: { podMonitor+: { scheme: scheme } } },
      // Timeout after which the scrape is ended. If not specified, the Prometheus global scrape interval is used.
      //
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { prometheus+: { podMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // Override pod selector to select pod objects.
      withSelectorOverride(selectorOverride): { prometheus+: { podMonitor+: { selectorOverride: selectorOverride } } },
      // Override pod selector to select pod objects.
      //
      // **Note:** This function merges passed data with existing values
      withSelectorOverrideMixin(selectorOverride): { prometheus+: { podMonitor+: { selectorOverride+: selectorOverride } } },
      // TargetLimit defines a limit on the number of scraped targets that will be accepted.
      //
      // Default: `0`
      withTargetLimit(targetLimit): { prometheus+: { podMonitor+: { targetLimit: targetLimit } } },
      // TLS configuration to use when scraping the endpoint.
      withTlsConfig(tlsConfig): { prometheus+: { podMonitor+: { tlsConfig: tlsConfig } } },
      // TLS configuration to use when scraping the endpoint.
      //
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { prometheus+: { podMonitor+: { tlsConfig+: tlsConfig } } },
    },
    withMonitor(monitor): { prometheus+: { monitor: monitor } },
    // **Note:** This function merges passed data with existing values
    withMonitorMixin(monitor): { prometheus+: { monitor+: monitor } },
    // PodMonitor defines monitoring for a set of pods. ref. https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api-reference/api.md#podmonitor Using a PodMonitor may be preferred in some environments where there is very large number of Node Exporter endpoints (1000+) behind a single service. The PodMonitor is disabled by default. When switching from ServiceMonitor to PodMonitor, the time series resulting from the configuration through PodMonitor may have different labels. For instance, there will not be the service label any longer which might affect PromQL queries selecting that label.
    withPodMonitor(podMonitor): { prometheus+: { podMonitor: podMonitor } },
    // PodMonitor defines monitoring for a set of pods. ref. https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api-reference/api.md#podmonitor Using a PodMonitor may be preferred in some environments where there is very large number of Node Exporter endpoints (1000+) behind a single service. The PodMonitor is disabled by default. When switching from ServiceMonitor to PodMonitor, the time series resulting from the configuration through PodMonitor may have different labels. For instance, there will not be the service label any longer which might affect PromQL queries selecting that label.
    //
    // **Note:** This function merges passed data with existing values
    withPodMonitorMixin(podMonitor): { prometheus+: { podMonitor+: podMonitor } },
  },
  rbac: {
    // Default: `true`
    withCreate(create): { rbac+: { create: create } },
  },
  readinessProbe: {
    httpGet: {
      // Transforms each element using the function f.
      mapHttpHeaders(f): { readinessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
      withHttpHeaders(httpHeaders): { readinessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // **Note:** This function appends passed data to existing values
      withHttpHeadersMixin(httpHeaders): { readinessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // Default: `"http"`
      withScheme(scheme): { readinessProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Default: `3`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
    // Default: `0`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  securityContext: {
    // Default: `65534`
    withFsGroup(fsGroup): { securityContext+: { fsGroup: fsGroup } },
    // Default: `65534`
    withRunAsGroup(runAsGroup): { securityContext+: { runAsGroup: runAsGroup } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
    // Default: `65534`
    withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
  },
  // Service configuration
  service: {
    // Dual stack settings for the service https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services
    ipDualStack: {
      // Transforms each element using the function f.
      mapIpFamilies(f): { service+: { ipDualStack+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      // Default: `false`
      withEnabled(enabled): { service+: { ipDualStack+: { enabled: enabled } } },
      withIpFamilies(ipFamilies): { service+: { ipDualStack+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { service+: { ipDualStack+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // Default: `"PreferDualStack"`
      withIpFamilyPolicy(ipFamilyPolicy): { service+: { ipDualStack+: { ipFamilyPolicy: ipFamilyPolicy } } },
    },
    // Additional annotations and labels for the service
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // Additional annotations and labels for the service
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // IP address for type ClusterIP
    //
    // Default: `""`
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    // Creating a service is enabled by default
    //
    // Default: `true`
    withEnabled(enabled): { service+: { enabled: enabled } },
    // External/Internal traffic policy setting (Cluster, Local) https://kubernetes.io/docs/reference/networking/virtual-ips/#traffic-policies
    //
    // Default: `""`
    withExternalTrafficPolicy(externalTrafficPolicy): { service+: { externalTrafficPolicy: externalTrafficPolicy } },
    // Default: `""`
    withInternalTrafficPolicy(internalTrafficPolicy): { service+: { internalTrafficPolicy: internalTrafficPolicy } },
    // Dual stack settings for the service https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services
    withIpDualStack(ipDualStack): { service+: { ipDualStack: ipDualStack } },
    // Dual stack settings for the service https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services
    //
    // **Note:** This function merges passed data with existing values
    withIpDualStackMixin(ipDualStack): { service+: { ipDualStack+: ipDualStack } },
    withLabels(labels): { service+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { service+: { labels+: labels } },
    // If true, node exporter will listen on all interfaces
    //
    // Default: `true`
    withListenOnAllInterfaces(listenOnAllInterfaces): { service+: { listenOnAllInterfaces: listenOnAllInterfaces } },
    // Port number for service type NodePort
    withNodePort(nodePort): { service+: { nodePort: nodePort } },
    // Default service port. Sets the port of the exposed container as well (NE or kubeRBACProxy). Use "servicePort" below if changing the service port only is desired.
    //
    // Default: `9100`
    withPort(port): { service+: { port: port } },
    // Name of the service port. Sets the port name of the main container (NE) as well.
    //
    // Default: `"metrics"`
    withPortName(portName): { service+: { portName: portName } },
    // Service port. Use this field if you wish to set a different service port without changing the container port ("port" above).
    //
    // Default: `""`
    withServicePort(servicePort): { service+: { servicePort: servicePort } },
    // Targeted port in the pod. Must refer to an open container port ("port" or "portName"). (IntOrString)
    //
    // Default: `9100`
    withTargetPort(targetPort): { service+: { targetPort: targetPort } },
    // Service type
    //
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { serviceAccount+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Specifies whether a ServiceAccount should be created
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    withImagePullSecrets(imagePullSecrets): { serviceAccount+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { serviceAccount+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // The name of the ServiceAccount to use. If not set and create is true, a name is generated using the fullname template
    withName(name): { serviceAccount+: { name: name } },
  },
  // Enable or disable container termination message settings https://kubernetes.io/docs/tasks/debug/debug-application/determine-reason-pod-failure/
  terminationMessageParams: {
    // Default: `false`
    withEnabled(enabled): { terminationMessageParams+: { enabled: enabled } },
    // If enabled, specify the path for termination messages
    //
    // Default: `"/dev/termination-log"`
    withTerminationMessagePath(terminationMessagePath): { terminationMessageParams+: { terminationMessagePath: terminationMessagePath } },
    // If enabled, specify the policy for termination messages
    //
    // Default: `"File"`
    withTerminationMessagePolicy(terminationMessagePolicy): { terminationMessageParams+: { terminationMessagePolicy: terminationMessagePolicy } },
  },
  // tlsSecret refers to an existing secret holding TLS items: client CA certificate, private key and certificate. secretName and volumeName can be templated. If enabled, volume volumeName gets created on secret secretName. The volume's resources will be used by kube-rbac-proxy if kubeRBACProxy.tls.enabled is set.
  tlsSecret: {
    // Key with client CA certificate (optional)
    //
    // Default: `""`
    withCaItem(caItem): { tlsSecret+: { caItem: caItem } },
    // Key with certificate
    //
    // Default: `"tls.crt"`
    withCertItem(certItem): { tlsSecret+: { certItem: certItem } },
    // Default: `false`
    withEnabled(enabled): { tlsSecret+: { enabled: enabled } },
    // Key with private key
    //
    // Default: `"tls.key"`
    withKeyItem(keyItem): { tlsSecret+: { keyItem: keyItem } },
    // Name of an existing secret
    //
    // Default: `"prometheus-node-exporter-tls"`
    withSecretName(secretName): { tlsSecret+: { secretName: secretName } },
    // Name of the volume to be created
    //
    // Default: `"prometheus-node-exporter-tls"`
    withVolumeName(volumeName): { tlsSecret+: { volumeName: volumeName } },
  },
  // Helpers to construct a single item of `tolerations`.
  tolerations: {
    // Default: `"NoSchedule"`
    withEffect(effect): { effect: effect },
    // Default: `"Exists"`
    withOperator(operator): { operator: operator },
  },
  // Customize the updateStrategy if set
  updateStrategy: {
    rollingUpdate: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { updateStrategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } },
    },
    withRollingUpdate(rollingUpdate): { updateStrategy+: { rollingUpdate: rollingUpdate } },
    // **Note:** This function merges passed data with existing values
    withRollingUpdateMixin(rollingUpdate): { updateStrategy+: { rollingUpdate+: rollingUpdate } },
    // Default: `"RollingUpdate"`
    withType(type): { updateStrategy+: { type: type } },
  },
  // Enable vertical pod autoscaler support for prometheus-node-exporter
  verticalPodAutoscaler: {
    // Transforms each element using the function f.
    mapControlledResources(f): { verticalPodAutoscaler+: { controlledResources: std.map(f, super.controlledResources) } },
    // List of resources that the vertical pod autoscaler can control. Defaults to cpu and memory
    withControlledResources(controlledResources): { verticalPodAutoscaler+: { controlledResources: if std.isArray(v=controlledResources) then controlledResources else [controlledResources] } },
    // List of resources that the vertical pod autoscaler can control. Defaults to cpu and memory
    //
    // **Note:** This function appends passed data to existing values
    withControlledResourcesMixin(controlledResources): { verticalPodAutoscaler+: { controlledResources+: if std.isArray(v=controlledResources) then controlledResources else [controlledResources] } },
    // Default: `false`
    withEnabled(enabled): { verticalPodAutoscaler+: { enabled: enabled } },
    // Define the max allowed resources for the pod
    withMaxAllowed(maxAllowed): { verticalPodAutoscaler+: { maxAllowed: maxAllowed } },
    // Define the max allowed resources for the pod
    //
    // **Note:** This function merges passed data with existing values
    withMaxAllowedMixin(maxAllowed): { verticalPodAutoscaler+: { maxAllowed+: maxAllowed } },
    // Define the min allowed resources for the pod
    withMinAllowed(minAllowed): { verticalPodAutoscaler+: { minAllowed: minAllowed } },
    // Define the min allowed resources for the pod
    //
    // **Note:** This function merges passed data with existing values
    withMinAllowedMixin(minAllowed): { verticalPodAutoscaler+: { minAllowed+: minAllowed } },
  },
  // Assign a group of affinity scheduling rules The default nodeAffinity excludes Fargate nodes and virtual kubelets from scheduling unless overridden by hard node affinity set in the field.
  withAffinity(affinity): { affinity: affinity },
  // Assign a group of affinity scheduling rules The default nodeAffinity excludes Fargate nodes and virtual kubelets from scheduling unless overridden by hard node affinity set in the field.
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Extra labels to attach to all resources (can be templated)
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Extra labels to attach to all resources (can be templated)
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  withConfigmaps(configmaps): { configmaps: if std.isArray(v=configmaps) then configmaps else [configmaps] },
  // **Note:** This function appends passed data to existing values
  withConfigmapsMixin(configmaps): { configmaps+: if std.isArray(v=configmaps) then configmaps else [configmaps] },
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  // Annotations to be added to node exporter daemonset
  withDaemonsetAnnotations(daemonsetAnnotations): { daemonsetAnnotations: daemonsetAnnotations },
  // Annotations to be added to node exporter daemonset
  //
  // **Note:** This function merges passed data with existing values
  withDaemonsetAnnotationsMixin(daemonsetAnnotations): { daemonsetAnnotations+: daemonsetAnnotations },
  withDefaultArgs(defaultArgs): { defaultArgs: if std.isArray(v=defaultArgs) then defaultArgs else [defaultArgs] },
  // **Note:** This function appends passed data to existing values
  withDefaultArgsMixin(defaultArgs): { defaultArgs+: if std.isArray(v=defaultArgs) then defaultArgs else [defaultArgs] },
  // Custom DNS configuration to be added to prometheus-node-exporter pods
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // Custom DNS configuration to be added to prometheus-node-exporter pods
  //
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  // DNS policy for prometheus-node-exporter pods When hostNetwork is true, you typically want "Default" or "ClusterFirstWithHostNet"
  //
  // Default: `""`
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  // for deployments that have node_exporter deployed outside of the cluster, list their addresses here
  withEndpoints(endpoints): { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] },
  // for deployments that have node_exporter deployed outside of the cluster, list their addresses here
  //
  // **Note:** This function appends passed data to existing values
  withEndpointsMixin(endpoints): { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] },
  // Additional environment variables that will be passed to the daemonset
  withEnv(env): { env: env },
  // Additional environment variables that will be passed to the daemonset
  //
  // **Note:** This function merges passed data with existing values
  withEnvMixin(env): { env+: env },
  withExtraArgs(extraArgs): { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] },
  // **Note:** This function appends passed data to existing values
  withExtraArgsMixin(extraArgs): { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] },
  withExtraHostVolumeMounts(extraHostVolumeMounts): { extraHostVolumeMounts: if std.isArray(v=extraHostVolumeMounts) then extraHostVolumeMounts else [extraHostVolumeMounts] },
  // **Note:** This function appends passed data to existing values
  withExtraHostVolumeMountsMixin(extraHostVolumeMounts): { extraHostVolumeMounts+: if std.isArray(v=extraHostVolumeMounts) then extraHostVolumeMounts else [extraHostVolumeMounts] },
  withExtraInitContainers(extraInitContainers): { extraInitContainers: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  // **Note:** This function appends passed data to existing values
  withExtraInitContainersMixin(extraInitContainers): { extraInitContainers+: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  // Extra manifests to deploy as an array
  withExtraManifests(extraManifests): { extraManifests: if std.isArray(v=extraManifests) then extraManifests else [extraManifests] },
  // Extra manifests to deploy as an array
  //
  // **Note:** This function appends passed data to existing values
  withExtraManifestsMixin(extraManifests): { extraManifests+: if std.isArray(v=extraManifests) then extraManifests else [extraManifests] },
  // Extra volume mounts in the node-exporter container
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Extra volume mounts in the node-exporter container
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Extra volumes to become available in the pod
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Extra volumes to become available in the pod
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // Share the host ipc namespace
  //
  // Default: `false`
  withHostIPC(hostIPC): { hostIPC: hostIPC },
  // Expose the service to the host network
  //
  // Default: `true`
  withHostNetwork(hostNetwork): { hostNetwork: hostNetwork },
  // Share the host process ID namespace
  //
  // Default: `true`
  withHostPID(hostPID): { hostPID: hostPID },
  // Mount the node's proc file system (/proc) at /host/proc in the container
  withHostProcFsMount(hostProcFsMount): { hostProcFsMount: hostProcFsMount },
  // Mount the node's proc file system (/proc) at /host/proc in the container
  //
  // **Note:** This function merges passed data with existing values
  withHostProcFsMountMixin(hostProcFsMount): { hostProcFsMount+: hostProcFsMount },
  // Mount the node's root file system (/) at /host/root in the container
  withHostRootFsMount(hostRootFsMount): { hostRootFsMount: hostRootFsMount },
  // Mount the node's root file system (/) at /host/root in the container
  //
  // **Note:** This function merges passed data with existing values
  withHostRootFsMountMixin(hostRootFsMount): { hostRootFsMount+: hostRootFsMount },
  // Mount the node's sys file system (/sys) at /host/sys in the container
  withHostSysFsMount(hostSysFsMount): { hostSysFsMount: hostSysFsMount },
  // Mount the node's sys file system (/sys) at /host/sys in the container
  //
  // **Note:** This function merges passed data with existing values
  withHostSysFsMountMixin(hostSysFsMount): { hostSysFsMount+: hostSysFsMount },
  // hostUsers should be `true` or `~` if hostNetwork is true for more information on the limitations of hostUsers see https://kubernetes.io/docs/concepts/workloads/pods/user-namespaces/#limitations
  withHostUsers(hostUsers): { hostUsers: hostUsers },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Configure kube-rbac-proxy. When enabled, creates a kube-rbac-proxy to protect the node-exporter http endpoint. The requests are served through the same service but requests are HTTPS.
  withKubeRBACProxy(kubeRBACProxy): { kubeRBACProxy: kubeRBACProxy },
  // Configure kube-rbac-proxy. When enabled, creates a kube-rbac-proxy to protect the node-exporter http endpoint. The requests are served through the same service but requests are HTTPS.
  //
  // **Note:** This function merges passed data with existing values
  withKubeRBACProxyMixin(kubeRBACProxy): { kubeRBACProxy+: kubeRBACProxy },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  // Set a NetworkPolicy with: ingress only on service.port or custom policy no egress permitted
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // Set a NetworkPolicy with: ingress only on service.port or custom policy no egress permitted
  //
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPermissionInitContainer(permissionInitContainer): { permissionInitContainer: permissionInitContainer },
  // **Note:** This function merges passed data with existing values
  withPermissionInitContainerMixin(permissionInitContainer): { permissionInitContainer+: permissionInitContainer },
  // Annotations to be added to node exporter pods
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Annotations to be added to node exporter pods
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // Extra labels to add to node exporter pods (can be templated)
  withPodLabels(podLabels): { podLabels: podLabels },
  // Extra labels to add to node exporter pods (can be templated)
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPrometheus(prometheus): { prometheus: prometheus },
  // **Note:** This function merges passed data with existing values
  withPrometheusMixin(prometheus): { prometheus+: prometheus },
  // Prometheus scrape service annotation flag
  //
  // Default: `true`
  withPrometheusScrape(prometheusScrape): { prometheusScrape: prometheusScrape },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // set to true to add the release label so scraping of the servicemonitor with kube-prometheus-stack works out of the box
  //
  // Default: `false`
  withReleaseLabel(releaseLabel): { releaseLabel: releaseLabel },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // Specify the container restart policy passed to the Node Export container Possible Values: Always (default)|OnFailure|Never
  withRestartPolicy(restartPolicy): { restartPolicy: restartPolicy },
  // Number of old history to retain to allow rollback Default Kubernetes value is set to 10
  //
  // Default: `10`
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  withSecrets(secrets): { secrets: if std.isArray(v=secrets) then secrets else [secrets] },
  // **Note:** This function appends passed data to existing values
  withSecretsMixin(secrets): { secrets+: if std.isArray(v=secrets) then secrets else [secrets] },
  withSecurityContext(securityContext): { securityContext: securityContext },
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  // Service configuration
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // Service configuration
  //
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withSidecarHostVolumeMounts(sidecarHostVolumeMounts): { sidecarHostVolumeMounts: if std.isArray(v=sidecarHostVolumeMounts) then sidecarHostVolumeMounts else [sidecarHostVolumeMounts] },
  // **Note:** This function appends passed data to existing values
  withSidecarHostVolumeMountsMixin(sidecarHostVolumeMounts): { sidecarHostVolumeMounts+: if std.isArray(v=sidecarHostVolumeMounts) then sidecarHostVolumeMounts else [sidecarHostVolumeMounts] },
  withSidecarVolumeMount(sidecarVolumeMount): { sidecarVolumeMount: if std.isArray(v=sidecarVolumeMount) then sidecarVolumeMount else [sidecarVolumeMount] },
  // **Note:** This function appends passed data to existing values
  withSidecarVolumeMountMixin(sidecarVolumeMount): { sidecarVolumeMount+: if std.isArray(v=sidecarVolumeMount) then sidecarVolumeMount else [sidecarVolumeMount] },
  withSidecars(sidecars): { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] },
  // **Note:** This function appends passed data to existing values
  withSidecarsMixin(sidecars): { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] },
  // Specify grace period for graceful termination of pods. Defaults to 30 if null or not specified
  withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { terminationGracePeriodSeconds: terminationGracePeriodSeconds },
  // Enable or disable container termination message settings https://kubernetes.io/docs/tasks/debug/debug-application/determine-reason-pod-failure/
  withTerminationMessageParams(terminationMessageParams): { terminationMessageParams: terminationMessageParams },
  // Enable or disable container termination message settings https://kubernetes.io/docs/tasks/debug/debug-application/determine-reason-pod-failure/
  //
  // **Note:** This function merges passed data with existing values
  withTerminationMessageParamsMixin(terminationMessageParams): { terminationMessageParams+: terminationMessageParams },
  // tlsSecret refers to an existing secret holding TLS items: client CA certificate, private key and certificate. secretName and volumeName can be templated. If enabled, volume volumeName gets created on secret secretName. The volume's resources will be used by kube-rbac-proxy if kubeRBACProxy.tls.enabled is set.
  withTlsSecret(tlsSecret): { tlsSecret: tlsSecret },
  // tlsSecret refers to an existing secret holding TLS items: client CA certificate, private key and certificate. secretName and volumeName can be templated. If enabled, volume volumeName gets created on secret secretName. The volume's resources will be used by kube-rbac-proxy if kubeRBACProxy.tls.enabled is set.
  //
  // **Note:** This function merges passed data with existing values
  withTlsSecretMixin(tlsSecret): { tlsSecret+: tlsSecret },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Customize the updateStrategy if set
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  // Customize the updateStrategy if set
  //
  // **Note:** This function merges passed data with existing values
  withUpdateStrategyMixin(updateStrategy): { updateStrategy+: updateStrategy },
  // Override app version for feature gates when image.tag is not a plain semver (for example "latest"). Digests and full image refs in image.tag are normalized automatically for comparison; use image.digest when pinning with registry/repository.
  //
  // Default: `""`
  withVersion(version): { version: version },
  // Enable vertical pod autoscaler support for prometheus-node-exporter
  withVerticalPodAutoscaler(verticalPodAutoscaler): { verticalPodAutoscaler: verticalPodAutoscaler },
  // Enable vertical pod autoscaler support for prometheus-node-exporter
  //
  // **Note:** This function merges passed data with existing values
  withVerticalPodAutoscalerMixin(verticalPodAutoscaler): { verticalPodAutoscaler+: verticalPodAutoscaler },
}
