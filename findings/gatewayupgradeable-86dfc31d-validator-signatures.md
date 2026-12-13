---
id: gatewayupgradeable-86dfc31d-validator-signatures
format: 2
title: Paused Router Protocol gateway trusts forgeable ECDSA validator signatures
status: confirmed
severity: MEDIUM
justification: Forged validator keys could pass any message to the apps it serves; an admin can upgrade the gateway.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x86dfc31d9cb3280ee1eb1096caa9fc66299af973"
  name: "GatewayUpgradeable"
  project: router-protocol
  label:
  code: verified
  code_url: https://etherscan.io/address/0x86dfc31d9cb3280ee1eb1096caa9fc66299af973#code
  proxy_of: "0xac589f48f94134db8671acd31f4da55ce43e318c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb1b64005b11350a94c4d069eff4215592d98f2e2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the gateway paused, or upgrade it to check post-quantum validator signatures before unpausing.
evidence_level: source
checks:
- {"id": "verify", "source": "0xac589f48f94134db8671acd31f4da55ce43e318c", "file": "contracts/GatewayUpgradeable.sol", "line": 390, "has": "checkCheckpointAndVerifySigs(_currentValset, _sigs, encodedABI);", "says": "iReceive checks the validators' signatures over the request", "for": ["what", "evidence-1"]}
- {"id": "threshold", "source": "0xac589f48f94134db8671acd31f4da55ce43e318c", "file": "contracts/GatewayUpgradeable.sol", "line": 362, "has": "SignatureUtils.checkValidatorSignatures(_valsetArgs, _sigs, digest, Utils.CONSTANT_POWER_THRESHOLD);", "says": "against the stored validator set and a fixed power threshold", "for": ["what", "evidence-1"]}
- {"id": "power", "source": "0xac589f48f94134db8671acd31f4da55ce43e318c", "file": "contracts/Utils.sol", "line": 65, "has": "uint64 constant CONSTANT_POWER_THRESHOLD = 2863311531;", "says": "the threshold is a constant, two thirds of 2^32", "for": ["notes"]}
- {"id": "ecdsa", "source": "0xac589f48f94134db8671acd31f4da55ce43e318c", "file": "contracts/SignatureUtils.sol", "line": 18, "has": "return _signer == ECDSA.recover(_messageDigest, r, s, v);", "says": "each validator signature is recovered with ECDSA", "for": ["what", "evidence-1", "justification"]}
- {"id": "handler", "source": "0xac589f48f94134db8671acd31f4da55ce43e318c", "file": "contracts/GatewayUpgradeable.sol", "line": 446, "has": "(execFlag, execData) = requestPayload.handlerAddress.call(", "says": "the gateway then calls the handler the signed request names", "for": ["what", "evidence-2"]}
- {"id": "fwdgw", "call": "0xc21e4ebd1d92036cb467b53fe3258f219d909eb9", "fn": "gatewayContract()(address)", "is": "0x86dfc31d9cb3280ee1eb1096caa9fc66299af973", "says": "Router's AssetForwarder takes messages from this gateway", "for": ["evidence-2"]}
- {"id": "fwdpay", "source": "0xc21e4ebd1d92036cb467b53fe3258f219d909eb9", "file": "AssetForwarder.sol", "line": 2113, "has": "IERC20(tokens[i]).safeTransfer(recipient, amounts[i]);", "says": "on such a message the AssetForwarder pays out the tokens and amounts it names", "for": ["evidence-2", "what"]}
- {"id": "fwdonly", "source": "0xc21e4ebd1d92036cb467b53fe3258f219d909eb9", "file": "AssetForwarder.sol", "line": 2098, "has": "if (msg.sender != address(gatewayContract)) revert InvalidGateway();", "says": "its only check on the caller is that it is the gateway", "for": ["evidence-2"]}
- {"id": "fwdusdc", "call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0xc21e4ebd1d92036cb467b53fe3258f219d909eb9"], "is": 0, "says": "the AssetForwarder holds no USDC", "for": ["evidence-2"]}
- {"id": "fwdusdt", "call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xc21e4ebd1d92036cb467b53fe3258f219d909eb9"], "is": 0, "says": "nor USDT", "for": ["evidence-2"]}
- {"id": "fwdweth", "call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0xc21e4ebd1d92036cb467b53fe3258f219d909eb9"], "is": 0, "says": "nor WETH", "for": ["evidence-2"]}
- {"id": "paused", "call": "0x86dfc31d9cb3280ee1eb1096caa9fc66299af973", "fn": "paused()(bool)", "is": true, "says": "the gateway is paused at the block", "for": ["what", "evidence-3", "action"]}
- {"id": "unpause", "source": "0xac589f48f94134db8671acd31f4da55ce43e318c", "file": "contracts/GatewayUpgradeable.sol", "line": 131, "has": "function unpause() external onlyRole(PAUSER) {", "says": "a pauser can unpause it", "for": ["evidence-3"]}
- {"id": "pauser", "call": "0x86dfc31d9cb3280ee1eb1096caa9fc66299af973", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x539440820030c4994db4e31b6b800deafd503688728f932addfe7a410515c14c", "0xb1b64005b11350a94c4d069eff4215592d98f2e2"], "is": true, "says": "0xb1b64005 holds the pauser role", "for": ["evidence-3"]}
- {"id": "upg", "source": "0xac589f48f94134db8671acd31f4da55ce43e318c", "file": "contracts/GatewayUpgradeable.sol", "line": 234, "has": "function _authorizeUpgrade(address newImplementation) internal virtual override onlyRole(DEFAULT_ADMIN_ROLE) {}", "says": "the default admin can upgrade the gateway's code", "for": ["evidence-3", "justification", "action", "admin"]}
- {"id": "admin", "call": "0x86dfc31d9cb3280ee1eb1096caa9fc66299af973", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xb1b64005b11350a94c4d069eff4215592d98f2e2"], "is": true, "says": "0xb1b64005 holds the default admin role", "for": ["evidence-3", "justification", "admin"]}
- {"id": "eoa", "code": "0xb1b64005b11350a94c4d069eff4215592d98f2e2", "is": "empty", "says": "that admin is an account with no code", "for": ["evidence-3"]}
- {"id": "team", "source": "0xac589f48f94134db8671acd31f4da55ce43e318c", "file": "contracts/GatewayUpgradeable.sol", "line": 18, "has": "@author Router Protocol", "says": "the verified source names Router Protocol", "for": ["project"]}
sources:
- who: "skylenet:T-01a261d8-b065-7686-84b2-a0cefe093544"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: iReceive checks ECDSA validator signatures against a 2/3 power threshold (GatewayUpgradeable.sol 362, 390; SignatureUtils.sol 18) and calls the named handler; paused; one EOA admin can upgrade"
  claims: "6d7967201fd088c6d46979a0803855c09ea82289c29df02a145965645015aada"
related: []
---

## What happens

Router Protocol's Ethereum gateway executes a cross-chain request once validators whose power passes a fixed threshold sign it with ECDSA, then calls the app the request names. A quantum computer could forge those keys and send any request. The gateway is paused at the block.

## Evidence

- The [gateway's code](https://etherscan.io/address/0xac589f48f94134db8671acd31f4da55ce43e318c#code) recovers each validator signature with ECDSA and sums their power against a fixed threshold, two thirds of 2^32.
- Router's [AssetForwarder](https://etherscan.io/address/0xc21e4ebd1d92036cb467b53fe3258f219d909eb9#code) pays out any tokens a gateway message names; it holds no USDC, USDT or WETH.
- The gateway is paused; an [account with no code](https://etherscan.io/address/0xb1b64005b11350a94c4d069eff4215592d98f2e2) holds its pauser and admin roles and can unpause or upgrade it.

## Reviewer notes

### Mechanism

The ERC1967 proxy runs GatewayUpgradeable (UUPS). iReceive (369-468), behind whenNotPaused, encodes the request, requires the supplied validator set to match the stored checkpoint and checkValidatorSignatures (SignatureUtils 21-72) to pass 2/3 of 2^32 in power with ECDSA signatures. It then mints ROUTE through the vault for routeAmount, optionally asks an app-chosen security module, and calls handlerAddress.iReceive with the signed sender and packet. The AssetForwarder accepts a call from the gateway whose sender string hashes to its stored middleware and transfers the listed tokens. The validator set updates itself through updateValset, signed by the current set, so new keys stay ECDSA. A post-quantum fix is an upgrade by the default admin: MEDIUM.

### Checks

- eth_getCode at block 26,590,000: 708 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xac589f48f94134db8671acd31f4da55ce43e318c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- the verified source of 0xac589f48f94134db8671acd31f4da55ce43e318c can upgrade: _authorizeUpgrade in GatewayUpgradeable does not always revert
- Sourcify/Blockscout for 0x86dfc31d9cb3280ee1eb1096caa9fc66299af973: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xac589f48f94134db8671acd31f4da55ce43e318c: verified, name GatewayUpgradeable
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The vault 0x6d427d8c is not a minter of the ROUTE token proxy 0x60f67e10 (hasRole MINTER_ROLE false), so a request with a route amount reverts; only the handler call remains.
- Blockscout names 0xb1b64005 as the gateway's deployer; other holders of the admin and pauser roles were not enumerated. Apps other than the AssetForwarder that trust this gateway were not searched.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judgment written for issue #1435; proposed MEDIUM.
- 2026-12-10: confirmed for #1502 (parithosh:01a257ba-645f); the gateway paused at the block; MEDIUM kept.
