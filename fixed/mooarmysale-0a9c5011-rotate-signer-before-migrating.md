---
id: mooarmysale-0a9c5011-rotate-signer-before-migrating
format: 2
title: MooArmy sale stops taking payments if its voucher signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a9c50112a1fa2f36a2ccd92b2067b39a76fd89f'
  name: MooArmySale
  code: verified
  code_url: https://etherscan.io/address/0x0a9c50112a1fa2f36a2ccd92b2067b39a76fd89f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcf75121a39c586bc0a67cffe40aff055e2e5756f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the voucher signer with setOracleSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0a9c50112a1fa2f36a2ccd92b2067b39a76fd89f'
  file: src/MooArmySale.sol
  line: 337
  has: address signer = ecrecover(digest, v, r, s);
  says: the voucher signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0a9c50112a1fa2f36a2ccd92b2067b39a76fd89f'
  file: src/MooArmySale.sol
  line: 180
  has: if (recoveredSigner != oracleSigner) revert InvalidSignature();
  says: a token purchase reverts unless the recovered signer is the stored oracleSigner
  for:
  - evidence-1
  - justification
  - what
- id: compare-eth
  source: '0x0a9c50112a1fa2f36a2ccd92b2067b39a76fd89f'
  file: src/MooArmySale.sol
  line: 251
  has: if (recoveredSigner != oracleSigner) revert InvalidSignature();
  says: an ETH purchase reverts unless the recovered signer is the stored oracleSigner
  for:
  - what
- id: setter
  source: '0x0a9c50112a1fa2f36a2ccd92b2067b39a76fd89f'
  file: src/MooArmySale.sol
  lines:
  - 348
  - 352
  has: function setOracleSigner(address _newSigner) external onlyOwner {
  says: the owner can replace the oracle signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x0a9c50112a1fa2f36a2ccd92b2067b39a76fd89f'
  fn: owner()(address)
  is: '0xcf75121a39c586bc0a67cffe40aff055e2e5756f'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-eoa
  nonce: '0xcf75121a39c586bc0a67cffe40aff055e2e5756f'
  is: 45
  says: the owner is an account that has sent 45 transactions
  for:
  - evidence-2
- id: signer
  call: '0x0a9c50112a1fa2f36a2ccd92b2067b39a76fd89f'
  fn: oracleSigner()(address)
  is: '0x4b20f740b1b8faf73ae97ec7cb744e9f6048eed2'
  says: the stored oracle signer at the block
  for:
  - notes
- id: signer-code
  code: '0x4b20f740b1b8faf73ae97ec7cb744e9f6048eed2'
  is: empty
  says: the oracle signer has no code yet
  for:
  - notes
- id: eth-on
  call: '0x0a9c50112a1fa2f36a2ccd92b2067b39a76fd89f'
  fn: supportsETH()(bool)
  is: true
  says: ETH purchases are enabled
  for:
  - notes
- id: usdt
  call: '0x0a9c50112a1fa2f36a2ccd92b2067b39a76fd89f'
  fn: supportedTokens(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT is accepted
  for:
  - notes
- id: withdraw
  source: '0x0a9c50112a1fa2f36a2ccd92b2067b39a76fd89f'
  file: src/MooArmySale.sol
  line: 373
  has: function withdrawPayment(address _token, address _to, uint256 _amount) external onlyOwner {
  says: the owner withdraws the payment tokens the sale receives
  for:
  - whose
- id: withdraweth
  source: '0x0a9c50112a1fa2f36a2ccd92b2067b39a76fd89f'
  file: src/MooArmySale.sol
  line: 399
  has: function withdrawETH(address payable _to, uint256 _amount) external onlyOwner {
  says: the owner withdraws the ETH the sale receives
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0a9c5011, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MooArmySale: purchases need a voucher signed by one stored oracle key; the live owner can replace
    it. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both purchase paths require the voucher signer to equal oracleSigner; the live owner replaces it with setOracleSigner: PQ-17, covered."
  claims: "28ec2ac6732924a13730965ae790c51c6aff2b80b3072db13e1c59cc7c352d38"
related: []
---

## What happens

Buyers pay this sale in tokens or ETH only with a voucher signed by one stored oracle key, checked with ECDSA. If that key's account moves to real code, every purchase reverts until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x0a9c50112a1fa2f36a2ccd92b2067b39a76fd89f#code) recovers the voucher signature with ecrecover and reverts unless it is the stored oracleSigner.
- The [owner](https://etherscan.io/address/0xcf75121a39c586bc0a67cffe40aff055e2e5756f) can replace the oracle signer with setOracleSigner.

## Reviewer notes

### Mechanism

buyWithSignature (lines 162-217) and buyWithSignatureETH (lines 225-279) hash the voucher with EIP-712, recover its signer in _recoverSigner (ecrecover at line 337) and revert with InvalidSignature unless it equals the stored oracleSigner (lines 180 and 251). Only then is the buyer's payment taken. setOracleSigner (lines 348-352, onlyOwner) replaces the key. At block 26,438,999 oracleSigner is 0x4b20f740b1b8faf73ae97ec7cb744e9f6048eed2, an account without code that has sent no transaction (presumed live), and owner is 0xcf75121a39c586bc0a67cffe40aff055e2e5756f, an account without code with nonce 45. USDT and USDC are accepted and ETH purchases are on. The owner withdraws tokens and ETH with withdrawPayment and withdrawETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or other path for a signer with real code: _recoverSigner (lines 307-341) only calls ecrecover, and both purchase functions compare with oracleSigner.
- Ruled out: a purchase path without the voucher: the only functions that take a payment are buyWithSignature and buyWithSignatureETH, both signed; receive() accepts ETH but records no purchase.
- Ruled out: a signature another party relies on (rated): a buyer pays only in the same call that checks the voucher, so an unused voucher costs the buyer nothing if the signer migrates.
- Ruled out: a fixed gas amount: ecrecover is called with all gas (line 337).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
