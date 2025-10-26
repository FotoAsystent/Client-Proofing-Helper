return {
    LrSdkVersion = 14.0,
    LrSdkMinimumVersion = 6.0,
    LrToolkitIdentifier = 'pl.fotoasystent.clientproofinghelper.v040.public',
    LrPluginName = 'Client Proofing Helper',

    LrInitPlugin = 'Init.lua',

    LrExportServiceProvider = {
        title = 'Client Proofing Helper',
        file = 'ClientProofingExportProvider.lua',
    },

    VERSION = { major=0, minor=4, revision=0, build=0 },
}