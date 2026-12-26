---
id: superbridgeproxy-1b031b4a-fixed-signer
format: 2
title: Bridge router stops routing if its fixed signer's account gets real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, users lose the bridge call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09'
  name: SuperbridgeProxy
  code: verified
  code_url: https://etherscan.io/address/0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3252925029cb25bdc753311a140029fe985b4b8a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a replacement with another signer and move users to it before the fixed signing key's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09'
  file: SuperbridgeProxy.sol
  line: 1824
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(keccak256(payload)), signature)
  says: the signature is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: constant
  source: '0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09'
  file: SuperbridgeProxy.sol
  line: 1825
  has: == 0xD410910E6CDEc5975Fa8D46e575Af3c3Ebb0ca3d,
  says: the recovered address must equal a constant written in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pure
  source: '0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09'
  file: SuperbridgeProxy.sol
  lines:
  - 1819
  - 1822
  has: pure
  says: the signature check reads no storage, so no setter can change the signer
  for:
  - action
  - justification
  - what
- id: erc20
  source: '0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09'
  file: SuperbridgeProxy.sol
  lines:
  - 1777
  - 1781
  has: _validateSignature(
  says: callErc20 checks the signature before it moves tokens
  for:
  - what
- id: eth
  source: '0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09'
  file: SuperbridgeProxy.sol
  line: 1810
  has: _validateSignature(abi.encode(address(this), block.chainid, params, call), signature);
  says: callEth checks the signature before it makes the call
  for:
  - what
- id: pull
  source: '0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09'
  file: SuperbridgeProxy.sol
  line: 1786
  has: msg.sender, address(this), tokenParams.total
  says: the tokens routed are the caller's own, pulled in the same call
  for:
  - what
  - whose
- id: in-bytecode
  bytecode: '0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09'
  has: d410910e6cdec5975fa8d46e575af3c3ebb0ca3d
  says: the signer address is a constant in the deployed code
  for:
  - evidence-1
- id: no-upgrade
  selector: '0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo
  for:
  - justification
  - what
- id: no-upgrade-call
  selector: '0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall
  for:
  - justification
  - what
- id: signer-code
  code: '0xd410910e6cdec5975fa8d46e575af3c3ebb0ca3d'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xd410910e6cdec5975fa8d46e575af3c3ebb0ca3d'
  is: 0
  says: the signing key has never sent a transaction, so it is presumed live
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: who-sends
  source: '0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09'
  file: 'SuperbridgeProxy.sol'
  line: 1786
  has: 'msg.sender, address(this), tokenParams.total'
  says: 'the call takes the tokens from its sender, the user'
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-1b031b4a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SuperbridgeProxy routes ERC-20 and ETH transfers only with an ECDSA signature from 0xD410..ca3d,
    written into the code (no storage read, no upgrade, no ERC-1271). PQ-17 notice, INFORMATIONAL from MEDIUM: breaks
    only if that key moves to real code; signatures are used in the same call. The old note described a presale,
    which was other code. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: callErc20 and callEth require recovery to the constant 0xD410..ca3d; no storage read for it, no upgrade, no ERC-1271"
  claims: "1a87d5a384ee2555bb7cd1352d26869b1c084a4f14ac5794fa5e7202d937b98c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: users need the key's signature and lose the bridge call; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "6ed323720aecb5a72d7ecb125e77f9cf6f55388892bdd9e87bcce5a1c191d949"
related: []
---

## What happens

This contract passes users' tokens and ETH on to bridges, and runs each call only with a signature from one key fixed in its code. If that key's account takes real code, every transfer it routes is refused until a new contract replaces it. Users can't make the key vouch.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x1b031b4a2606dd9ac39519d5b50ec64b1ce36d09#code) requires the recovered signer to equal the constant 0xD410910E6CDEc5975Fa8D46e575Af3c3Ebb0ca3d.

## Reviewer notes

### Mechanism

callErc20 (lines 1771-1802) and callEth (lines 1804-1817) both call _validateSignature (lines 1819-1828) before doing anything. It recovers an EIP-191 signature over the call's parameters with OpenZeppelin ECDSA.recover and requires the result to equal the constant 0xD410910E6CDEc5975Fa8D46e575Af3c3Ebb0ca3d; the function is pure, so no stored value can change the signer. callErc20 pulls the tokens from msg.sender, approves the bridge, makes the call and revokes the approval in the same transaction, so the contract holds nothing by design (0 ETH at the block). The contract is not a proxy and has no upgrade function; the owner (0x3252925029cb25bdc753311a140029fe985b4b8a, an account with no code) can only withdraw ETH and tokens to the fixed address 0x518acaf4658ec61abe35b5566cff18c6f19cab9d. The signing key's account has no code and has never sent a transaction at the block. Under the amended EIP-8151 only the key's own code could vouch for its signature. Users lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: _validateSignature has only ECDSA.recover (lines 1819-1828).
- Ruled out: a setter or upgrade for the signer: the check is a pure function with a constant (lines 1819-1825), and the code has neither upgradeTo nor upgradeToAndCall.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.tryRecover calls ecrecover as a Solidity builtin (line 1369), which forwards all gas.
- Ruled out: a direct path for the signer: both functions require the signature whoever calls them, so the key holder has no call of its own that does the same act.
- Ruled out: a signature checked later: each signature is checked in the same call that uses it, so nothing is relied on beforehand.
- Ruled out: the earlier note described a presale with deposits and claims; the verified code at this address is a bridge router (SuperbridgeProxy), so that description was of other code.
- Ruled out: the key already being a contract: the signer's account has no code and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
