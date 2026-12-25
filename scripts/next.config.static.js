module.exports = {
  eslint: {
    ignoreDuringBuilds: true,
  },
  exportPathMap: async function () {
    return {
      '/': { page: '/' },
      '/about': { page: '/about' },
      '/embed': { page: '/embed' },
    }
  },
  webpack: (config, options) => {
    config.module.rules.push({
      test: /\.js$/,
      include: /node_modules\/graphql-language-service-parser/,
      use: [options.defaultLoaders.babel],
    })
    config.plugins.push(
      new options.webpack.IgnorePlugin({
        resourceRegExp: /\.html$/,
        contextRegExp: /node_modules/,
      })
    )
    config.plugins.push(
      new options.webpack.IgnorePlugin({
        resourceRegExp: /\.css$/,
        contextRegExp: /node_modules\/codemirror\/mode/,
      })
    )
    return config
  },
}
