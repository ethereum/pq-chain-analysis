---
id: bridge-261a69e6-rotate-signer-before-migrating
format: 2
title: Bridge's signing key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signing key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x261a69e6315b95d9ef824b72d983f8089f982f17'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59#code
  proxy_of: '0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59'
  copies: 2
  family: d086e0e08fbc852b47ffb5f6f4ee6791
  upgradeable: 'yes'
  admin: '0xe1d284abf585da9898e094e0991a153a088c03ef'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signing key with setPublicKey before the current key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59'
  file: contracts/lib/Verify.sol
  line: 25
  has: address addr = ecrecover(hashMessage, v, r, s);
  says: verify recovers the signer of the message with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59'
  file: contracts/lib/Verify.sol
  line: 26
  has: if (publicKey == addr) {
  says: verify accepts the signature only when the recovered address equals the stored key
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59'
  file: contracts/lib/Verify.sol
  lines:
  - 32
  - 33
  has: function setPublicKey(address _key) public onlyOwner {
  says: the owner replaces the stored key with setPublicKey
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59'
  file: contracts/Bridge.sol
  lines:
  - 140
  - 158
  has: '"Invalid signature"'
  says: mintToken requires a valid signature before paying out
  for:
  - what
- id: revoke
  source: '0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59'
  file: contracts/Pool.sol
  line: 78
  has: require(verify(hash_, _sign), "Invalid signature");
  says: revokeLiquidity requires a valid signature before sending out the pool balance
  for:
  - what
- id: key
  call: '0x261a69e6315b95d9ef824b72d983f8089f982f17'
  fn: getPublicKey()(address)
  from: '0x43f970fb4256763b3c03bed26df01ebda6f488a5'
  is: '0x5767a8ede4d14595162920c4019a5e79d685ff67'
  says: the stored signing key at the block, read as the owner
  for:
  - what
- id: signercode
  code: '0x5767a8ede4d14595162920c4019a5e79d685ff67'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: owner
  call: '0x261a69e6315b95d9ef824b72d983f8089f982f17'
  fn: owner()(address)
  is: '0x43f970fb4256763b3c03bed26df01ebda6f488a5'
  says: the owner that can call setPublicKey
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x43f970fb4256763b3c03bed26df01ebda6f488a5'
  is: 96
  says: the owner account has sent 96 transactions
  for:
  - evidence-2
  - justification
- id: paused
  call: '0x261a69e6315b95d9ef824b72d983f8089f982f17'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: setkey-stranger
  call: '0x261a69e6315b95d9ef824b72d983f8089f982f17'
  data: '0x097eb7590000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: setPublicKey from an account that is not the owner reverts
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-261a69e6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bridge proxy: mintToken, mintTokens and revokeLiquidity each need an ECDSA signature matching one
    stored key (no code), no ERC-1271; the live owner, who also owns the ProxyAdmin, can replace it with setPublicKey.
    Not paused. Migration notice, PQ-17, INFORMATIONAL; not PQ-15. Refuter agreed. Corrections by the reader after
    verify_card rejected it as unproven: added a check that setPublicKey from a non-owner reverts, and dropped ''no
    function releases pool funds without the signature''.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (Verify.sol:25-26) needs ecrecover to equal the stored key; owner-only setPublicKey (32-33, stranger call reverts) rotates it; not paused, key has no code at the block"
  claims: "3e7d326158f407c945e8a6deefa1cd874ac7d8d508ecfa65bc7e308060532349"
related: []
---

## What happens

This bridge releases mints and pool withdrawals only with an ECDSA signature from one stored key, set by the owner. If that key's account takes real code, both stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x961e0ab7114d3f66e6d92c46acc1bcab85b89e59#code) recovers the signer with ecrecover and accepts it only if it equals the stored key.
- setPublicKey replaces the key and only the [owner](https://etherscan.io/address/0x43f970fb4256763b3c03bed26df01ebda6f488a5) can call it.

## Reviewer notes

### Mechanism

The proxy runs Bridge. mintToken and mintTokens (Bridge.sol 132-258) and revokeLiquidity (Pool.sol 70-111) call verify (Verify.sol 11-30), which reads r, s, v from the signature, calls ecrecover and returns true only when the result equals the private publicKey. mintToken pays the receiver and the fee receiver; revokeLiquidity sends the whole ETH or token balance of the pool to _to. setPublicKey (Verify.sol 32-34, onlyOwner) replaces the key. At block 26,438,999 the key is 0x5767a8ede4d14595162920c4019a5e79d685ff67, an account without code; the owner 0x43f9...88a5 is an account without code that has sent 96 transactions and also owns the ProxyAdmin; the contract is not paused. Under EIP-8151, once the key's account holds real code ecrecover returns nothing, verify fails and every signed path reverts with Invalid signature until the owner sets a new key. The owner calls setPublicKey directly, not by signature, so it can still rotate after migrating its own account.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or second path for a signer with code: verify has none (Verify.sol 11-30).
- Ruled out: an unset key, which would accept invalid signatures: the stored key is set and has no code at the block.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all available gas.
- Ruled out: the dossier lists no copies or dependents; holdings in unpriced tokens and recent use were not read, so the card claims neither.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
