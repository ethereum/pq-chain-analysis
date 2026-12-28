---
id: superbridgeproxy-b4fd4803-fixed-signer
format: 2
title: Bridge forwarder stops if its fixed signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, bridge users lose the bridge call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  name: SuperbridgeProxy
  code: verified
  code_url: https://etherscan.io/address/0xb4fd48038f0ad22155497f182052c94ab851c596#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0f7718d929b55d5d63fc76e052cfe604c8ec0834'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signing key's account free of real code, or move users to a new deployment with another key before
  it migrates.
evidence_level: source
checks:
- id: sig
  source: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  file: SuperbridgeProxy.sol
  lines:
  - 1845
  - 1848
  has: == 0xD410910E6CDEc5975Fa8D46e575Af3c3Ebb0ca3d
  says: the recovered ECDSA signer must equal a constant address written in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc20-path
  source: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  file: SuperbridgeProxy.sol
  lines:
  - 1789
  - 1793
  has: _validateSignature(
  says: callErc20 checks the signature before it moves anything
  for:
  - evidence-1
  - what
- id: eth-path
  source: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  file: SuperbridgeProxy.sol
  line: 1830
  has: _validateSignature(abi.encode(address(this), block.chainid, params, call), signature);
  says: callEth checks the same signature
  for:
  - evidence-1
  - what
- id: pull
  source: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  file: SuperbridgeProxy.sol
  lines:
  - 1805
  - 1807
  has: msg.sender, address(this), tokenParams.total
  says: callErc20 moves the caller's own tokens
  for:
  - what
  - whose
- id: no-upgrade
  selector: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
- id: no-1967
  storage: '0xb4fd48038f0ad22155497f182052c94ab851c596'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
  - what
- id: signer-code
  code: '0xd410910e6cdec5975fa8d46e575af3c3ebb0ca3d'
  is: empty
  says: the signing key's account has no code at the block, so it still signs
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb4fd48038f0ad22155497f182052c94ab851c596'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - justification
- id: "who-sends"
  source: "0xb4fd48038f0ad22155497f182052c94ab851c596"
  file: "SuperbridgeProxy.sol"
  line: 1806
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-b4fd4803, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Superbridge forwarder (not a proxy, initialized, live owner): callErc20 and callEth
    accept only a signature recovered to the constant 0xd410...ca3d in a pure check, no setter, upgrade or ERC-1271;
    owner functions only withdraw; holds 0 ETH. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice); dormancy
    is an open question. Refuter agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified Superbridge forwarder (not a proxy, initialized, live owner): callErc20 and callEth accept only a signature recovered to the constant 0xd410...ca3d in a pure check, no setter, upgrade or..."
  claims: "6e79a0054c06c98709fd2097e614e117b73234b125ebcc4c91df3ee62c73a6b9"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant signer, no upgrade or setter (checked); each call checks the signature before moving anything, the contract holds 0 ETH, and owner sweeps need no signature."
  claims: "e166631cb8ec8df712ca772e1e0b47ff17d061c79bde9597a536beca23480a39"
related: []
---

## What happens

This contract takes a user's ETH or tokens and forwards them in a bridge call only when the call carries a signature of one key written into its code. No function or upgrade can replace that key. If its account takes real code, every bridge call is refused. Bridge users cannot make it vouch.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xb4fd48038f0ad22155497f182052c94ab851c596#code) requires the ECDSA signer to equal the constant 0xD410…ca3d; callErc20 and callEth both call it.

## Reviewer notes

### Mechanism

callErc20 and callEth (SuperbridgeProxy.sol, lines 1783-1839) call _validateSignature over (this, chainid, params, call); lines 1845-1849 recover the signer with OpenZeppelin ECDSA (all gas forwarded to the precompile) and require it to equal the constant 0xD410910E6CDEc5975Fa8D46e575Af3c3Ebb0ca3d, with no ERC-1271 branch. callErc20 then pulls the user's tokens (line 1805), approves the bridge, makes the signed call and revokes the approval. The key has no setter and the contract has no upgrade path, so only a new deployment changes it. Owner functions withdrawEther, withdrawToken and sweep need no signature and send everything to the constant 0x518A…Ab9d, so nothing is locked. At the block the signer address has no code and has sent no transaction (a backend signing key, presumed live); the owner 0x0f77…0834 is an EOA with 201 transactions; the contract holds 0 ETH. Amended text: bridge users need the key's signature and lose the bridge call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: _validateSignature has no code-size or ERC-1271 branch (lines 1845-1849).
- Ruled out: fixed gas: ECDSA.tryRecover calls ecrecover with all gas (line 1369), so no gas amount is fixed.
- Ruled out: rechecked signature: the quote signature is checked in the same call that uses it, so this is a notice, not a rated finding.
- Ruled out: replaceable key: no setter for the signer, no upgradeTo selector and an empty EIP-1967 slot.
- Ruled out: locked funds: the contract holds 0 ETH at the block, and the owner sweep functions need no signature.
- In use: about 25,900 transactions reached it through 0x7678…1455 from block 22,000,000 on, the last at block 26,296,625.
- Who runs it and holds the key 0xD410…ca3d is not named by any verified source; the finding doesn't rest on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
