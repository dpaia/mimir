{
  // Make queriers compartment-aware.
  local perCompartmentQuerierArgs = if !$._config.compartments_ingester_enabled then {} else $.mimirCompartmentsCommonArgs {
    // The querier reads each read compartment's dedicated blocks bucket, resolving the
    // '<read-compartment-id>' placeholder per compartment. This overrides the single bucket name set by
    // blocksStorageConfig, and is required: with compartments enabled the querier fails to start unless
    // the blocks bucket name contains the placeholder.
    [
    if $._config.storage_backend == 'gcs' then 'blocks-storage.gcs.bucket-name'
    else if $._config.storage_backend == 's3' then 'blocks-storage.s3.bucket-name'
    else if $._config.storage_backend == 'azure' then 'blocks-storage.azure.container-name'
    else error 'compartments do not support the "%s" storage backend' % $._config.storage_backend
    ]: $._config.compartments_blocks_storage_bucket_name,
  },

  querier_args+:: perCompartmentQuerierArgs,
  querier_zone_a_args+:: perCompartmentQuerierArgs,
  querier_zone_b_args+:: perCompartmentQuerierArgs,
  querier_zone_c_args+:: perCompartmentQuerierArgs,
}
