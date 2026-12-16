---
id: hnxcoin-a46b3e10-rotate-signer-before-migrating
format: 2
title: HNXCoin claims stop if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code; the admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  name: HNXCoin
  code: verified
  code_url: https://etherscan.io/address/0xa46b3e109b176ecef4f76f173e4170cea660f454#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: code
  code: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  is: contract
  bytes: 18090
  says: the address holds 18,090 bytes of real code at the block
  for:
  - notes
- id: recover
  source: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  file: HNXCoin.sol
  line: 1879
  has: address signer = ECDSA.recover(orderHash, signature);
  says: verifySingleData recovers the signature with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  file: HNXCoin.sol
  line: 1880
  has: return (signer == m_opSigner);
  says: the recovered address must equal the stored signer m_opSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  file: HNXCoin.sol
  line: 1663
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover calls the ecrecover precompile
  for:
  - justification
  - what
- id: zero
  source: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  file: HNXCoin.sol
  lines:
  - 1664
  - 1666
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a zero result from ecrecover is treated as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  file: HNXCoin.sol
  line: 1595
  has: _throwError(error);
  says: ECDSA.recover reverts when recovery fails
  for:
  - what
- id: claim
  source: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  file: HNXCoin.sol
  lines:
  - 2090
  - 2097
  has: this.claimHNX.selector
  says: claimHNX passes the caller and its selector into the claim check
  for:
  - evidence-1
  - what
- id: claim-check
  source: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  file: HNXCoin.sol
  lines:
  - 1914
  - 1919
  has: verifySingleData(msg.sender, nonce, amount, tag, selt, signature)
  says: claimHNX mints only after verifySingleData returns true
  for:
  - what
- id: mint
  source: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  file: HNXCoin.sol
  lines:
  - 2105
  - 2120
  has: this.mintHNX.selector
  says: mintHNX uses the same check for a chosen acceptor
  for:
  - what
- id: no-1271
  bytecode: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  file: HNXCoin.sol
  lines:
  - 2008
  - 2016
  has: m_opSigner = signer;
  says: setSigner, restricted to the admin role, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: signer-slot
  storage: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  slot: 9
  is: '0x000000000000000000000000062cbd1fd00e5653931fe0078ec4e8754181702e'
  says: the stored signer at the block is 0x062cbd1fd00e5653931fe0078ec4e8754181702e
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x062cbd1fd00e5653931fe0078ec4e8754181702e'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x062cbd1fd00e5653931fe0078ec4e8754181702e'
  is: 16
  says: the signer's account has sent 16 transactions
  for:
  - notes
- id: paused
  call: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
  - what
- id: admin-role
  call: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x22f4fc10e240fca677cf9cbec6b6dcb34762ed1f'
  is: true
  says: 0x22f4fc10e240fca677cf9cbec6b6dcb34762ed1f holds the admin role at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-code
  code: '0x22f4fc10e240fca677cf9cbec6b6dcb34762ed1f'
  is: empty
  says: the admin role holder has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-nonce
  nonce: '0x22f4fc10e240fca677cf9cbec6b6dcb34762ed1f'
  is: 41
  says: the admin role holder has sent 41 transactions
  for:
  - notes
- id: mint-role
  source: '0xa46b3e109b176ecef4f76f173e4170cea660f454'
  file: HNXCoin.sol
  lines:
  - 1933
  - 1940
  has: onlyRole(ROLE_OP_EXECUTOR)
  says: mintHNX's _mintCoin requires the operation executor role
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a46b3e10, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): HNXCoin checks claimHNX and executor-gated
    mintHNX against a stored ECDSA signer (m_opSigner, slot 9) that setSigner replaces; DEFAULT_ADMIN_ROLE is held
    by a live EOA. At block 26,438,999 the contract is unpaused and the signer 0x062cbd1fd00e5653931fe0078ec4e8754181702e
    has no code (nonce 16), so the signed path is live; a signer account taking real code stops recovering until
    replaced, a 7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: claimHNX/mintHNX recover ECDSA and compare with stored m_opSigner, setSigner is DEFAULT_ADMIN_ROLE held by a live EOA, signer is a code-less EOA with nonce 16, contract unpaused."
  claims: "b6095fead94e0909e0da1e6db88361a156bdb5d53d955ddfb9c8e8f5f35ff7bc"
related: []
---

## What happens

HNXCoin mints tokens in claimHNX and executor-gated mintHNX on its signer's ECDSA signature. If that signer's account takes real code, recovery returns nothing and claims stop; EIP-7702 delegations still work. The path is live at the block: unpaused, and the signer is an account without code.

## Evidence

- [claimHNX](https://etherscan.io/address/0xa46b3e109b176ecef4f76f173e4170cea660f454#code) recovers the signature with ECDSA and compares it with the stored signer; neither ERC-1271 selector is in the code.
- [setSigner](https://etherscan.io/address/0xa46b3e109b176ecef4f76f173e4170cea660f454#code) replaces the stored signer and requires the admin role; [0x22f4…ed1f](https://etherscan.io/address/0x22f4fc10e240fca677cf9cbec6b6dcb34762ed1f) holds that role and has no code.
- At the block the contract is unpaused and the stored signer is [0x062c…702e](https://etherscan.io/address/0x062cbd1fd00e5653931fe0078ec4e8754181702e), an account without code.

## Reviewer notes

### Mechanism

verifySingleData (HNXCoin.sol, lines 1868-1881) hashes tag, amount, nonce, addrUser and selector, recovers the signature with ECDSA.recover (line 1879) and compares the result with m_opSigner (line 1880). claimHNX (lines 2090-2097) passes msg.sender and its own selector to _claimCoin, which checks the per-caller nonce and requires verifySingleData (lines 1914-1919) before minting. mintHNX (lines 2105-2120) is executor-only and uses the same check for a chosen acceptor. ECDSA.tryRecover calls ecrecover (line 1663) and treats address(0) as an invalid signature (lines 1664-1666), and recover reverts on that error (line 1595), so under EIP-8151 a signer account with real code makes the check revert; an EIP-7702 delegation still recovers. setSigner (lines 2008-2016) writes m_opSigner and requires DEFAULT_ADMIN_ROLE. At the block m_opSigner (storage slot 9) is 0x062cbd1fd00e5653931fe0078ec4e8754181702e, an account with no code and nonce 16; 0x22f4fc10e240fca677cf9cbec6b6dcb34762ed1f holds DEFAULT_ADMIN_ROLE, has no code and nonce 41; paused() is false. _stakeCoin is internal with no external caller, so verifyArrayData is unreachable here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and verifySingleData compares the recovered address directly with m_opSigner with no branch for a signer with code.
- Ruled out: Key state: slot 9 holds 0x062cbd1fd00e5653931fe0078ec4e8754181702e at the block, an account with no code and nonce 16; the signer is set and is not a contract.
- Ruled out: Setter: setSigner is onlyRole(DEFAULT_ADMIN_ROLE); 0x22f4fc10e240fca677cf9cbec6b6dcb34762ed1f holds DEFAULT_ADMIN_ROLE (hasRole true), has no code and nonce 41, so the key can be replaced.
- Ruled out: Path closed: paused() is false and claimHNX has no guard other than the per-caller nonce and the signature; the signed path is live at the block.
- Ruled out: Breaks by itself: the dossier lists no replay or transaction of this address, and the contract sets no fixed gas for the recovery; nothing is shown to fail with nobody migrating.
- Ruled out: Fixed gas: ECDSA.recover calls the ecrecover precompile without a fixed gas amount.
- Ruled out: Staking path: verifyArrayData is called only by _stakeCoin, which is internal and has no external caller in BaseCoin or HNXCoin; it is unreachable here.
- Ruled out: Other functions: consumeHNX moves the caller's tokens to the treasury and the ERC-20 functions need no signer signature; only verifySingleData and verifyArrayData call ECDSA.recover in the source.
- Ruled out: Activity and replays: the dossier's scan and use blocks are empty, so no real transaction or replay is cited; the card rests on verified source and state reads at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
