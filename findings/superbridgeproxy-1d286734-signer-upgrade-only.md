---
id: superbridgeproxy-1d286734-signer-upgrade-only
format: 2
title: Superbridge router stops relaying calls if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, bridge users lose the bridge call and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d28673414bda19015a34762d968593d3130e102'
  name: SuperbridgeProxy
  project: superbridge
  code: verified
  code_url: https://etherscan.io/address/0xcec34a3781b54f253c59b04235f50425f8a968ec#code
  proxy_of: '0xcec34a3781b54f253c59b04235f50425f8a968ec'
  copies: 1
  upgradeable: 'yes'
  admin: '0x276457cc455d88b1416bcc3c54663c49a9aa56c1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before the signer account takes real code, have the ProxyAdmin's owner upgrade the proxy to code that trusts
  a new key.
evidence_level: source
checks:
- id: recover
  source: '0xcec34a3781b54f253c59b04235f50425f8a968ec'
  file: SuperbridgeProxy.sol
  lines:
  - 1814
  - 1817
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(keccak256(payload)), signature)
  says: the signature is recovered with ECDSA and compared with one address
  for:
  - evidence-1
  - justification
  - what
- id: constant
  source: '0xcec34a3781b54f253c59b04235f50425f8a968ec'
  file: SuperbridgeProxy.sol
  line: 1816
  has: == 0xD410910E6CDEc5975Fa8D46e575Af3c3Ebb0ca3d,
  says: the signer is a literal in the code
  for:
  - evidence-1
  - justification
  - what
- id: constbytes
  bytecode: '0xcec34a3781b54f253c59b04235f50425f8a968ec'
  has: 73d410910e6cdec5975fa8d46e575af3c3ebb0ca3d
  says: the implementation's runtime code pushes the signer as a constant
  for:
  - notes
- id: erc20
  source: '0xcec34a3781b54f253c59b04235f50425f8a968ec'
  file: SuperbridgeProxy.sol
  lines:
  - 1762
  - 1772
  has: _validateSignature(
  says: callErc20 checks the signature
  for:
  - evidence-1
  - what
- id: eth
  source: '0xcec34a3781b54f253c59b04235f50425f8a968ec'
  file: SuperbridgeProxy.sol
  line: 1801
  has: _validateSignature(abi.encode(address(this), block.chainid, params, call), signature);
  says: callEth checks the signature
  for:
  - evidence-1
  - what
- id: pull
  source: '0xcec34a3781b54f253c59b04235f50425f8a968ec'
  file: SuperbridgeProxy.sol
  lines:
  - 1776
  - 1778
  has: msg.sender, address(this), tokenParams.total
  says: the tokens bridged are the caller's, pulled in the same call
  for:
  - whose
- id: name
  source: '0xcec34a3781b54f253c59b04235f50425f8a968ec'
  file: SuperbridgeProxy.sol
  line: 1743
  has: contract SuperbridgeProxy is OwnableUpgradeable, ReentrancyGuardUpgradeable {
  says: the verified source names the contract SuperbridgeProxy
  for:
  - project
- id: badsig
  call: '0x1d28673414bda19015a34762d968593d3130e102'
  data: '0x8ff0018f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: invalid signature
  says: through the proxy, callEth with a signature of another key reverts on the signer check
  for:
  - what
- id: impl
  storage: '0x1d28673414bda19015a34762d968593d3130e102'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cec34a3781b54f253c59b04235f50425f8a968ec'
  says: the proxy runs SuperbridgeProxy 0xcec3…68ec
  for:
  - evidence-2
- id: padmin
  storage: '0x1d28673414bda19015a34762d968593d3130e102'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000276457cc455d88b1416bcc3c54663c49a9aa56c1'
  says: the proxy's admin is the ProxyAdmin 0x2764…56c1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  selector: '0x276457cc455d88b1416bcc3c54663c49a9aa56c1'
  fn: upgradeAndCall(address,address,bytes)
  says: the ProxyAdmin has upgradeAndCall, which replaces the proxy's code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paowner
  call: '0x276457cc455d88b1416bcc3c54663c49a9aa56c1'
  fn: owner()(address)
  is: '0xd3cedfc7b4cd9b5aa63aafcd0287c85fbfc188ab'
  says: the ProxyAdmin's owner is 0xd3ce…88ab
  for:
  - action
  - evidence-2
- id: owner
  call: '0x1d28673414bda19015a34762d968593d3130e102'
  fn: owner()(address)
  is: '0xd3cedfc7b4cd9b5aa63aafcd0287c85fbfc188ab'
  says: the same account owns the router
  for:
  - evidence-2
- id: ownercode
  code: '0xd3cedfc7b4cd9b5aa63aafcd0287c85fbfc188ab'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - action
- id: ownerlive
  nonce: '0xd3cedfc7b4cd9b5aa63aafcd0287c85fbfc188ab'
  is: 228
  says: the owner account sends transactions
  for:
  - action
- id: signercode
  code: '0xd410910e6cdec5975fa8d46e575af3c3ebb0ca3d'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0xd410910e6cdec5975fa8d46e575af3c3ebb0ca3d'
  is: 0
  says: the signer account has never sent a transaction; it signs off chain
  for:
  - notes
- id: "who-sends"
  source: "0xcec34a3781b54f253c59b04235f50425f8a968ec"
  file: "SuperbridgeProxy.sol"
  line: 1777
  has: "msg.sender, address(this), tokenParams.total"
  says: "callErc20 acts for its sender: bridge users send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1d286734, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Superbridge TransparentUpgradeableProxy running SuperbridgeProxy 0xcec3...68ec: callErc20 and callEth
    require ECDSA.recover to equal 0xD410...ca3d, hard-coded in a pure function, no ERC-1271. Only upgradeAndCall
    through the ProxyAdmin (owner 0xd3ce...88ab, a live EIP-7702-delegated account) replaces it: moved from fixed-signer
    to signer-upgrade-only, PQ-17, re-rated MEDIUM to INFORMATIONAL. Whether the signed path is dormant needs logs
    (open question). Refuter agreed; no correction by the reader. Candidate.'
- who: "reader-22"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Superbridge TransparentUpgradeableProxy running SuperbridgeProxy 0xcec3...68ec: callErc20 and callEth require ECDSA.recover to equal 0xD410...ca3d, hard-coded in a pure function, no ERC-1271. Only ..."
  claims: "2eed6771c0601893192b37785cfea7c6feb6c6994cc2e05968766391a58582c2"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge calls need a code-constant signer, replaced only by the ProxyAdmin owner's upgrade; tokens are pulled in the same call (pull ok), so nothing sits behind it"
  claims: "9f7348f10fc5e3591649e9eb75739eddaa2a7e57d5549d999951332644af770b"
related: []
---

## What happens

This Superbridge router forwards a user's bridge call only with a signature that ECDSA recovers to one signer address written into its code. If that account takes real code, every call fails until the proxy is upgraded. Bridge users cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xcec34a3781b54f253c59b04235f50425f8a968ec#code) requires the recovered address to equal a constant signer; callErc20 and callEth both call it.
- [The proxy](https://etherscan.io/address/0x1d28673414bda19015a34762d968593d3130e102#code) is upgraded by a ProxyAdmin whose [owner](https://etherscan.io/address/0xd3cedfc7b4cd9b5aa63aafcd0287c85fbfc188ab) also owns the router.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin TransparentUpgradeableProxy whose EIP-1967 implementation slot points at SuperbridgeProxy 0xcec3…68ec (initialized: owner() answers 0xd3ce…88ab). callErc20 (line 1762) and callEth (line 1795) call _validateSignature, which requires ECDSA.recover(toEthSignedMessageHash(keccak256(payload))) to equal 0xD410…0ca3d, a literal in the code (line 1816, PUSH20 in the runtime code). No function sets it; only an upgrade of the proxy replaces it, by ProxyAdmin 0x2764…56c1 (EIP-1967 admin slot; upgrade and upgradeAndCall selectors), whose owner() is 0xd3ce…88ab, an account with an EIP-7702 delegation and nonce 228 at the block. The same account owns the router and takes out any ETH or tokens with withdrawEther and withdrawToken by direct calls. The signer account has no code and nonce 0: it signs off chain only. A call with a signature that recovers another address reverts 'invalid signature' through the proxy at the block, so the check runs here. Under EIP-8151, once 0xD410… has real code the recovery returns nothing and both functions revert for every user; nothing is locked, since users' tokens are pulled from the caller within the same call and the contract holds $0. Amended text: bridge users need the key's signature and lose the bridge call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed-signer (the old root issue): the signer is a constant in the implementation, but the proxy's ProxyAdmin can upgrade it (upgrade, upgradeAndCall), so it is signer-upgrade-only.
- Ruled out: unused implementation: this address is the proxy users call and it is initialized; the bad-signature call reverts on the signer check through it.
- Ruled out: an ERC-1271 or code-size branch: _validateSignature has only the ECDSA comparison (lines 1810-1819).
- Ruled out: breaks by itself: the recovery goes through OpenZeppelin ECDSA with all gas forwarded; no fixed gas amount.
- Ruled out: a key already with code: the signer address has no code and no delegation at the block.
- Ruled out: funds locked: the owner withdraws any ETH or tokens by direct call (withdrawEther, withdrawToken); the tool values the holdings at $0.
- Last use: 467 transactions called it directly between blocks 22,282,613 and 22,896,990, none later up to the block. It is idle and not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
