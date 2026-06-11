# Proxy

[![Fly Deploy](https://github.com/RISCfuture/raccoonbets-proxy/actions/workflows/fly-deploy.yml/badge.svg)](https://github.com/RISCfuture/raccoonbets-proxy/actions/workflows/fly-deploy.yml)

nginx front door for Raccoon Bets at `api.raccoonbets.org`. Routes `/cable` to
the AnyCable app (`raccoonbets-anycable`) and everything else to the Rails API
(`raccoonbets-backend`).
