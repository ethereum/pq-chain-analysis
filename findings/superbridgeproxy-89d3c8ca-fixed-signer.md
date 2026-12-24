---
id: superbridgeproxy-89d3c8ca-fixed-signer
format: 2
title: Superbridge relay stops if its fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, users lose the bridge call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89d3c8ca994831d161a12143b90b0e2fe8012af5'
  name: SuperbridgeProxy
  code: verified
  code_url: https://etherscan.io/address/0x89d3c8ca994831d161a12143b90b0e2fe8012af5#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a contract with a new signer and move users to it before the signer's account takes real code.
evidence_level: source
checks:
- id: const
  source: '0x89d3c8ca994831d161a12143b90b0e2fe8012af5'
  file: SuperbridgeProxy.sol
  line: 1842
  has: == 0xD410910E6CDEc5975Fa8D46e575Af3c3Ebb0ca3d,
  says: the recovered signer must equal an address fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eth
  source: '0x89d3c8ca994831d161a12143b90b0e2fe8012af5'
  file: SuperbridgeProxy.sol
  line: 1827
  has: _validateSignature(abi.encode(address(this), block.chainid, params, call), signature);
  says: callEth checks the fixed signer's signature
  for:
  - evidence-1
  - what
- id: erc20
  source: '0x89d3c8ca994831d161a12143b90b0e2fe8012af5'
  file: SuperbridgeProxy.sol
  lines:
  - 1787
  - 1790
  has: _validateSignature(
  says: callErc20 checks the fixed signer's signature
  for:
  - evidence-1
  - what
- id: pull
  source: '0x89d3c8ca994831d161a12143b90b0e2fe8012af5'
  file: SuperbridgeProxy.sol
  lines:
  - 1801
  - 1803
  has: msg.sender, address(this), tokenParams.total
  says: callErc20 moves the user's own tokens
  for:
  - whose
- id: uninit
  storage: '0x89d3c8ca994831d161a12143b90b0e2fe8012af5'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: initialize() was never run here; callEth and callErc20 do not need it
  for:
  - notes
- id: signer
  code: '0xd410910e6cdec5975fa8d46e575af3c3ebb0ca3d'
  is: empty
  says: the fixed signer has no code at the block
  for:
  - justification
  - what
- id: who-sends
  source: '0x89d3c8ca994831d161a12143b90b0e2fe8012af5'
  file: 'SuperbridgeProxy.sol'
  line: 1796
  has: 'msg.sender,'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Superbridge proxy logic (verified): callEth and callErc20 work without setup and both need an
    ECDSA signature from a signer fixed in the code (0xd410...ca3d, plain, never sent), no setter. Re-rated from
    MEDIUM to INFORMATIONAL PQ-17; never initialized (owner zero), holds nothing. The refuter was unsure whether
    a proxy runs this code; the study''s runs.tsv counts none (proxies_here 0, run_by_proxy 0), so this address
    is the one to file, after the first author''s question was sent back.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature (SuperbridgeProxy.sol:1836-1845) requires ECDSA.recover to equal constant 0xD410\u2026ca3d for callEth and callErc20; no setter or other path exists"
  claims: "de764d114c10a935795d1a35fa3c84227e863a806581ec434dde1caddcc1c28a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: users need the key's signature and lose the bridge call; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "066a15556747cf3bbe75942092a08e12ce9c4e97bb7aa8a12352adb0f383a38c"
related: []
---

## What happens

This contract runs a bridge call for a user only when the call carries an ECDSA signature by one address fixed in its code. If that signer's account moves to real code, every call is refused. Users can't make the key vouch; an EIP-7702 delegation still works.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x89d3c8ca994831d161a12143b90b0e2fe8012af5#code) requires the recovered signer to equal a constant address, for both callEth and callErc20.

## Reviewer notes

### Mechanism

callEth (lines 1821-1834) and callErc20 (lines 1781-1819) call _validateSignature (lines 1836-1845), which recovers an Ethereum signed message over (this address, chain id, params, call) with ECDSA.recover and requires it to equal the constant 0xD410910E6CDEc5975Fa8D46e575Af3c3Ebb0ca3d. Neither function needs initialize(); at the block this address was never initialized (slot 0 is zero, owner() is zero), so the signed path is open here as deployed. callErc20 pulls the user's tokens with transferFrom from msg.sender. The address is no proxy and has no setter for the signer. Under the amended EIP-8151 only the key's own code could vouch for its signature. Users lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a way to replace the signer: it is a constant in _validateSignature (line 1842) and the contract is not a proxy; owner functions only withdraw to a fixed address.
- Ruled out: an ERC-1271 path for a signer with code: _validateSignature has none (lines 1836-1845).
- Ruled out: use through proxies: the study's tables count no proxy or delegate running this code, so this address is filed itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
