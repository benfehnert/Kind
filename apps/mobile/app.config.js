// A release build with no API address would silently point at localhost.
if (["preview", "production"].includes(process.env.EAS_BUILD_PROFILE) && !process.env.EXPO_PUBLIC_API_URL) {
  throw new Error("Set EXPO_PUBLIC_API_URL in the EAS environment for this build profile.");
}

module.exports = ({ config }) => ({
  ...config,
  experiments: {
    ...(config.experiments || {}),
    baseUrl: process.env.BASE_URL || '',
  },
});
