---
id: superbridgeproxy-1d286734-signer-key
format: 2
title: "Superbridge router runs any call one fixed ECDSA key signs"
status: confirmed
severity: MEDIUM
justification: "One forged key spends what users approved to the router; the proxy admin's owner can upgrade it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1d28673414bda19015a34762d968593d3130e102"
  name: "SuperbridgeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1d28673414bda19015a34762d968593d3130e102#code
  proxy_of: "0xcec34a3781b54f253c59b04235f50425f8a968ec"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x276457cc455d88b1416bcc3c54663c49a9aa56c1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the router to check a post-quantum signature, or to call only listed bridges."
evidence_level: source
checks:
- id: "recover"
  source: "0xcec34a3781b54f253c59b04235f50425f8a968ec"
  file: "SuperbridgeProxy.sol"
  lines: [1814, 1817]
  has: "ECDSA.recover(ECDSA.toEthSignedMessageHash(keccak256(payload)), signature)"
  says: "the signature is recovered with ECDSA and compared with one address"
  for:
  - evidence-1
  - what
- id: "constant"
  source: "0xcec34a3781b54f253c59b04235f50425f8a968ec"
  file: "SuperbridgeProxy.sol"
  line: 1816
  has: "== 0xD410910E6CDEc5975Fa8D46e575Af3c3Ebb0ca3d,"
  says: "the signer is a literal in the code"
  for:
  - evidence-1
  - what
- id: "erc20"
  source: "0xcec34a3781b54f253c59b04235f50425f8a968ec"
  file: "SuperbridgeProxy.sol"
  lines: [1762, 1772]
  has: "_validateSignature("
  says: "callErc20 checks the signature"
  for:
  - evidence-1
  - what
- id: "eth"
  source: "0xcec34a3781b54f253c59b04235f50425f8a968ec"
  file: "SuperbridgeProxy.sol"
  line: 1801
  has: "_validateSignature(abi.encode(address(this), block.chainid, params, call), signature);"
  says: "callEth checks the signature"
  for:
  - evidence-1
- id: "impl"
  storage: "0x1d28673414bda19015a34762d968593d3130e102"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000cec34a3781b54f253c59b04235f50425f8a968ec"
  says: "the proxy runs SuperbridgeProxy 0xcec3…68ec"
  for:
  - evidence-2
- id: "padmin"
  storage: "0x1d28673414bda19015a34762d968593d3130e102"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000276457cc455d88b1416bcc3c54663c49a9aa56c1"
  says: "the proxy's admin is the ProxyAdmin 0x2764…56c1"
  for:
  - evidence-2
- id: "upgrade"
  selector: "0x276457cc455d88b1416bcc3c54663c49a9aa56c1"
  fn: "upgradeAndCall(address,address,bytes)"
  says: "the ProxyAdmin has upgradeAndCall, which replaces the proxy's code"
  for:
  - evidence-2
  - justification
  - action
- id: "paowner"
  call: "0x276457cc455d88b1416bcc3c54663c49a9aa56c1"
  fn: "owner()(address)"
  is: "0xd3cedfc7b4cd9b5aa63aafcd0287c85fbfc188ab"
  says: "the ProxyAdmin's owner is 0xd3ce…88ab"
  for:
  - evidence-2
  - justification
  - action
- id: "pull"
  source: "0xcec34a3781b54f253c59b04235f50425f8a968ec"
  file: "SuperbridgeProxy.sol"
  lines: [1776, 1778]
  has: "msg.sender, address(this), tokenParams.total"
  says: "the tokens bridged are the caller's, pulled in the same call"
  for:
  - what
- id: "owner-now"
  call: "0x1d28673414bda19015a34762d968593d3130e102"
  fn: "owner()(address)"
  is: "0xd3cedfc7b4cd9b5aa63aafcd0287c85fbfc188ab"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "constbytes"
  bytecode: "0xcec34a3781b54f253c59b04235f50425f8a968ec"
  has: "73d410910e6cdec5975fa8d46e575af3c3ebb0ca3d"
  says: "the implementation's runtime code pushes the signer as a constant"
  for:
  - notes
  - evidence-1
  - justification
- id: "badsig"
  call: "0x1d28673414bda19015a34762d968593d3130e102"
  data: "0x8ff0018f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "invalid signature"
  says: "through the proxy, callEth with a signature of another key reverts on the signer check"
  for:
  - notes
  - evidence-1
  - justification
- id: "ownercode"
  code: "0xd3cedfc7b4cd9b5aa63aafcd0287c85fbfc188ab"
  is: "delegation"
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "the owner is an account with an EIP-7702 delegation, not real code"
  for:
  - notes
  - evidence-1
  - justification
- id: "ownerlive"
  nonce: "0xd3cedfc7b4cd9b5aa63aafcd0287c85fbfc188ab"
  says: "the owner account sends transactions"
  for:
  - notes
  - evidence-1
  - justification
  min: 228
- id: "signercode"
  code: "0xd410910e6cdec5975fa8d46e575af3c3ebb0ca3d"
  is: "empty"
  says: "the signer account has no code at the block"
  for:
  - notes
  - evidence-1
  - justification
- id: "signernonce"
  nonce: "0xd410910e6cdec5975fa8d46e575af3c3ebb0ca3d"
  says: "the signer account has never sent a transaction; it signs off chain"
  for:
  - notes
  - evidence-1
  - justification
  min: 0
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source: constant signer key, another key refused at the block; ProxyAdmin owner is a live key and can upgrade; MEDIUM per step 3."
  claims: "edd886456bb10f3e4eeb1d1e862fd749487846cbc4db0c7f487a9bfa944709c3"
related:
- superbridgeproxy-1d286734-signer-upgrade-only
---

## What happens

This router sends users' tokens on to bridges. It runs any call that one key, written into its code, has signed with ECDSA. A quantum attacker who derives the key can make it call a token and take what users still approve to it.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xcec34a3781b54f253c59b04235f50425f8a968ec#code) requires the recovered address to equal a constant signer; callErc20 and callEth both call it.
- [The proxy](https://etherscan.io/address/0x1d28673414bda19015a34762d968593d3130e102#code) is upgraded by a ProxyAdmin whose [owner](https://etherscan.io/address/0xd3cedfc7b4cd9b5aa63aafcd0287c85fbfc188ab) also owns the router.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin TransparentUpgradeableProxy whose EIP-1967 implementation slot points at SuperbridgeProxy 0xcec3…68ec (initialized: owner() answers 0xd3ce…88ab). callErc20 (line 1762) and callEth (line 1795) call _validateSignature, which requires ECDSA.recover(toEthSignedMessageHash(keccak256(payload))) to equal 0xD410…0ca3d, a literal in the code (line 1816, PUSH20 in the runtime code). The same account owns the router and takes out any ETH or tokens with withdrawEther and withdrawToken by direct calls. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the proxy admin's owner. At the block callEth refuses a signature of another key at the signer check, so the path runs; the signer is a key account without code that signs off chain, and the owner, who also owns the ProxyAdmin, is a live key account with an EIP-7702 delegation.

### Checks

- eth_getCode at block 26,700,000: 2,515 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xcec34a3781b54f253c59b04235f50425f8a968ec
- EIP-1967 admin slot at block 26,700,000: 0x276457cc455d88b1416bcc3c54663c49a9aa56c1
- Sourcify for 0x1d28673414bda19015a34762d968593d3130e102: verified, name TransparentUpgradeableProxy
- Etherscan for 0xcec34a3781b54f253c59b04235f50425f8a968ec: verified, name SuperbridgeProxy
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the constant signer, a refused signature of another key, the implementation, the ProxyAdmin and its owner read at the block; MEDIUM kept (exposure rubric, step 3: an upgrade by the ProxyAdmin's owner).