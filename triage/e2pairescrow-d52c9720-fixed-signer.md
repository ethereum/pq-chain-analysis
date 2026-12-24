---
id: e2pairescrow-d52c9720-fixed-signer
format: 2
title: Airdrop claims fail if the transit key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claim holders send the transit key's signature and cannot make its account vouch; the key is fixed at deployment.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xd52c972052ed9be589c2fa937f7e5d6ed85f868d"
  name: "e2pAirEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd52c972052ed9be589c2fa937f7e5d6ed85f868d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf8d1d34956cea24718cf8687588d6fedbc6d9aa6"
value:
  usd: 281
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the transit account free of real code while any claim link is unclaimed; the key cannot be replaced.
evidence_level: source
checks:
- id: transit-store
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  line: 312
  has: AIRDROP_TRANSIT_ADDRESS = _airdropTransitAddress;
  says: the deployment stores the transit address every claim check must match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  line: 333
  has: address retAddr = ecrecover(prefixedHash, _v, _r, _s);
  says: the transit check recovers the signature with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: hash-binds
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  lines:
  - 332
  - 333
  has: 'keccak256("\x19Ethereum Signed Message:\n32", _addressSigned, _referralAddress)'
  says: the transit signature covers the link's address and the referral address
  for:
  - what
- id: transit-require
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  line: 387
  has: require(verifyLinkPrivateKey(AIRDROP_TRANSIT_ADDRESS, _transitAddress, _referralAddress, _keyV, _keyR, _keyS));
  says: every claim must pass the transit key's signature against the stored address
  for:
  - what
- id: link-require
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  line: 390
  has: require(verifyReceiverAddress(_transitAddress, _recipient, _recipientV, _recipientR, _recipientS));
  says: every claim must also pass the link key's signature over the recipient
  for:
  - what
- id: link-recover
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  line: 355
  has: address retAddr = ecrecover(prefixedHash, _v, _r, _s);
  says: the link check recovers with ecrecover too
  for:
  - what
- id: pay
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  lines:
  - 453
  - 454
  has: _recipient.transfer(CLAIM_AMOUNT_ETH);
  says: an accepted claim pays the recipient the 0.09 ETH from the contract
  for:
  - what
- id: gates
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  lines:
  - 410
  - 423
  has: whenNotStopped
  says: withdraw runs only while the contract is neither paused nor stopped
  for:
  - evidence-2
- id: exit
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  lines:
  - 478
  - 480
  has: AIRDROPPER.transfer(address(this).balance);
  says: the airdropper can move the whole ether balance out with no signature check
  for:
  - action
  - evidence-2
  - whose
- id: design
  source: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  file: e2pAirEscrow.sol
  lines:
  - 260
  - 260
  has: Airdropper generates claim links
  says: the design gives the airdropper the transit key that signs the links
  for:
  - action
  - evidence-3
- id: erc1271
  selector: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: claim-eth
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: CLAIM_AMOUNT_ETH()(uint256)
  is: 5000000000000000
  says: each accepted claim pays 0.005 ETH
  for:
  - what
- id: claim-amount
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: CLAIM_AMOUNT()(uint256)
  is: 20000000000000000000
  says: tokens a claim moves
  for:
  - notes
- id: token-addr
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: TOKEN_ADDRESS()(address)
  is: '0x543ff227f64aa17ea132bf9886cab5db55dcaddf'
  says: the token leg at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  is: 185000000000000000
  says: the escrow holds 0.185 ETH
  for:
  - evidence-2
- id: not-paused
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: paused()(bool)
  is: false
  says: paused is False at the block
  for:
  - evidence-2
- id: not-stopped
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: stopped()(bool)
  is: false
  says: the contract is not stopped at the block
  for:
  - evidence-2
- id: transit
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: AIRDROP_TRANSIT_ADDRESS()(address)
  is: '0x71847341f180fd6e84aacead55ead8d4f23d4564'
  says: the stored transit address
  for:
  - evidence-3
  - what
- id: transit-code
  code: '0x71847341f180fd6e84aacead55ead8d4f23d4564'
  is: empty
  says: the transit account at the block
  for:
  - evidence-3
  - justification
  - what
- id: transit-nonce
  nonce: '0x71847341f180fd6e84aacead55ead8d4f23d4564'
  is: 0
  says: the transit key has sent 0 transactions
  for:
  - evidence-3
- id: airdropper
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: AIRDROPPER()(address)
  is: '0xf8d1d34956cea24718cf8687588d6fedbc6d9aa6'
  says: the airdropper
  for:
  - notes
- id: airdropper-code
  code: '0xf8d1d34956cea24718cf8687588d6fedbc6d9aa6'
  is: empty
  says: the airdropper's account at the block
  for:
  - notes
- id: exit-run
  call: '0xd52c972052ed9be589c2fa937f7e5d6ed85f868d'
  fn: getEtherBack()(bool)
  from: '0xf8d1d34956cea24718cf8687588d6fedbc6d9aa6'
  is: true
  says: called from the airdropper at the block it returns true, so the exit works
  for:
  - evidence-2
  - whose
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- e2pairescrow-f59e0f67-fixed-signer
---

## What happens

A claim link pays 0.005 ETH and a token amount once withdraw recovers the transit key over the link's address and the link key over the recipient. If the transit key's account takes real code, claims fail for their holders. Only that account's own code could vouch for the key again.

## Evidence

- The [verified source](https://etherscan.io/address/0xd52c972052ed9be589c2fa937f7e5d6ed85f868d#code) recovers the transit key's signature and requires it to match the address stored at deployment.
- At the block [this escrow](https://etherscan.io/address/0xd52c972052ed9be589c2fa937f7e5d6ed85f868d) holds 0.185 ETH, is not paused and not stopped, and the airdropper has a signature-free exit.
- The transit account [0x7184...4564](https://etherscan.io/address/0x71847341f180fd6e84aacead55ead8d4f23d4564) has no code and has sent 0 transactions; the design gives the airdropper the transit key.

## Reviewer notes

### Mechanism

Same verified e2pAirEscrow code as the card e2pairescrow-f59e0f67-fixed-signer. withdraw runs only while neither paused nor stopped and requires the link unused, the transit signature (recovered with ecrecover over the link's address and referral, compared with AIRDROP_TRANSIT_ADDRESS) and the link key's signature over the recipient. The constructor writes AIRDROP_TRANSIT_ADDRESS once; nothing else assigns it and there is no proxy. getEtherBack needs only the airdropper. At the block: transit 0x71847341f180fd6e84aacead55ead8d4f23d4564 (empty, nonce 0), airdropper 0xf8d1d34956cea24718cf8687588d6fedbc6d9aa6 (empty), paused False, balance 185000000000000000 wei, claim 5000000000000000 wei, token amount 20000000000000000000. Claim holders send the call and lose when it fails; only the transit account's own code could vouch: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 5,219 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xf8d1d34956cea24718cf8687588d6fedbc6d9aa6
- Sourcify for 0xd52c972052ed9be589c2fa937f7e5d6ed85f868d: verified, name e2pAirEscrow
- value at block 26,690,000: 0.18 ETH + 0 priced tokens = $281
- Not read: how many links remain unclaimed, which only the logs show.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of e2pairescrow-f59e0f67-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
