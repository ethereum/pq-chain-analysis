---
id: e2pairescrow-f59e0f67-fixed-signer
format: 2
title: Airdrop claims fail if the transit key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the transit key's account takes real code, and no function can replace that
  key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  name: e2pAirEscrow
  code: verified
  code_url: https://etherscan.io/address/0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61#code
  copies: 1
  upgradeable: 'no'
  admin: '0x31460f49eea93ef8255b42be019fb96f89cf0c49'
value:
  usd: 8445
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the transit account free of real code while any claim link is unclaimed; the key cannot be replaced.
evidence_level: source
checks:
- id: transit-store
  source: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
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
  source: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  file: e2pAirEscrow.sol
  line: 333
  has: address retAddr = ecrecover(prefixedHash, _v, _r, _s);
  says: the transit check recovers the signature with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: hash-binds
  source: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  file: e2pAirEscrow.sol
  lines:
  - 332
  - 333
  has: keccak256("\x19Ethereum Signed Message:\n32", _addressSigned, _referralAddress)
  says: the transit signature covers the link's address and the referral address
  for:
  - what
- id: transit-require
  source: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  file: e2pAirEscrow.sol
  line: 387
  has: require(verifyLinkPrivateKey(AIRDROP_TRANSIT_ADDRESS, _transitAddress, _referralAddress, _keyV, _keyR, _keyS));
  says: every claim must pass the transit key's signature against the stored address
  for:
  - what
- id: link-require
  source: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  file: e2pAirEscrow.sol
  line: 390
  has: require(verifyReceiverAddress(_transitAddress, _recipient, _recipientV, _recipientR, _recipientS));
  says: every claim must also pass the link key's signature over the recipient
  for:
  - what
- id: link-recover
  source: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  file: e2pAirEscrow.sol
  line: 355
  has: address retAddr = ecrecover(prefixedHash, _v, _r, _s);
  says: the link check recovers with ecrecover too
  for:
  - what
- id: claim-eth
  call: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  fn: CLAIM_AMOUNT_ETH()(uint256)
  is: 90000000000000000
  says: each accepted claim pays 0.09 ETH
  for:
  - what
- id: pay
  source: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  file: e2pAirEscrow.sol
  lines:
  - 453
  - 454
  has: _recipient.transfer(CLAIM_AMOUNT_ETH);
  says: an accepted claim pays the recipient the 0.09 ETH from the contract
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  is: 4680000000000000000
  says: the escrow holds 4.68 ETH of claims not yet paid
  for:
  - evidence-2
- id: not-paused
  call: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-2
- id: not-stopped
  call: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  fn: stopped()(bool)
  is: false
  says: the contract is not stopped at the block
  for:
  - evidence-2
- id: gates
  source: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  file: e2pAirEscrow.sol
  lines:
  - 410
  - 423
  has: whenNotStopped
  says: withdraw runs only while the contract is neither paused nor stopped
  for:
  - evidence-2
- id: transit-code
  code: '0x6ddbb9f261db6cf432610be51f4260c2c07beef3'
  is: empty
  says: the transit account holds no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: transit-nonce
  nonce: '0x6ddbb9f261db6cf432610be51f4260c2c07beef3'
  is: 0
  says: the transit key has never sent a transaction
  for:
  - evidence-3
- id: airdropper-code
  code: '0x31460f49eea93ef8255b42be019fb96f89cf0c49'
  is: delegation
  says: the airdropper's own account carries an EIP-7702 delegation; it is not the transit key
  for:
  - notes
- id: exit
  source: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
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
- id: exit-run
  call: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  fn: getEtherBack()(bool)
  from: '0x31460f49EEA93Ef8255b42be019FB96F89Cf0c49'
  is: true
  says: called from the airdropper at the block it returns true, so the exit works with the account as it is, delegation
    included
  for:
  - evidence-2
  - whose
- id: design
  source: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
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
  selector: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: claim-amount
  call: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  fn: CLAIM_AMOUNT()(uint256)
  is: 0
  says: no token moves on a claim
  for:
  - notes
- id: token-addr
  call: '0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61'
  fn: TOKEN_ADDRESS()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token leg is the zero address at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f59e0f67, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-176, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An E2P airdrop escrow, verified source at the block with a live path (holds 4.68 ETH of unpaid claims,
    52 by the constructor''s arithmetic; not paused; the transit account is a keyless, never-sent address): withdraw
    pays each claim link only after recovering the transit key''s signature against the constructor-stored transit
    address, which no function, setter or upgrade can replace. PQ-17, INFORMATIONAL migration notice, impact liveness,
    unfixed: third-party per the PQ-17 rulings: claim holders submit the transit key''s signatures and cannot make
    that account vouch, and the airdropper keeps a signature-free exit (getEtherBack), so nothing locks. The refuter
    agreed with no objections and added fresh proof: storage slot 6 still holds the constructor''s transit address,
    and a full two-signature claim chain reverts against the stored address and passes only when that slot is overridden.
    Open: how many claim links remain unclaimed (log-only), which scales the urgency, not the verdict.'
- who: "reader-176"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The constructor-stored transit key with no replacement, the double recovery and the airdropper's signature-free exit settle the card; the unclaimed-link count stays open as stated."
  claims: "a80850bce9112c171d8cf4a9b617a7f31bfeb4a6e2a3d4c3c3dea94155d3a571"
related: []
---

## What happens

A claim link pays 0.09 ETH once withdraw recovers the transit key over the link's address and the link key over the recipient. If the transit key's account takes real code, its recovery stops matching and claims fail for their holders. Only that account's own code could vouch for the key again.

## Evidence

- The [verified source](https://etherscan.io/address/0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61#code) recovers the transit key's signature and requires it to match the address stored at deployment.
- At the block it holds 4.68 ETH, is neither paused nor stopped, and the airdropper has a signature-free exit ([Etherscan](https://etherscan.io/address/0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61)).
- The transit account has no code and has never sent a transaction; the [design notes](https://etherscan.io/address/0xf59e0f67e6fd69d79b7e6bafd889ff133d708c61#code) give the airdropper the transit key.

## Reviewer notes

### Mechanism

withdraw (410-460) runs only while the contract is neither paused nor stopped (421-423) and requires checkWithdrawal (371-400): the link unused (384), the transit signature check (387) and the link signature check (390). verifyLinkPrivateKey (324-337) hashes the link's address and the referral address (332), recovers with ecrecover (333) and requires equality with AIRDROP_TRANSIT_ADDRESS. verifyReceiverAddress (347-357) recovers the link key over the recipient and requires equality with the transit address. The constructor (302-313) writes AIRDROP_TRANSIT_ADDRESS once; the whole verified file holds no other assignment to it, no ownership transfer and no proxy pattern, so the key is fixed for good with no upgrade path. A claim marks the link used (438) and pays the recipient 0.09 ETH (453-454); CLAIM_AMOUNT is 0 and TOKEN_ADDRESS is the zero address, so no token moves. getEtherBack (477-482) needs only the airdropper and sends the whole balance. At the block the contract is not paused, not stopped, holds 4.68 ETH; the transit account has no code and nonce 0; the airdropper's account carries an EIP-7702 delegation, and getEtherBack from it returns true. Under EIP-8151 an account with real code recovers to nothing and every claim reverts; an EIP-7702 delegation on the transit account would still recover. How many links remain unclaimed is readable only from logs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: both checks recover with ecrecover and compare plain addresses (333, 355); the final ERC-1271 selector is absent from the runtime code.
- Ruled out: A gas amount fixed in the code: both recoveries call ecrecover directly with no gas amount; the dossier lists no replays for this row.
- Ruled out: A closed path: not paused, not stopped, still holding 4.68 ETH of unpaid claims; stop is irreversible but false.
- Ruled out: A token leg blocking claims: CLAIM_AMOUNT is 0 and TOKEN_ADDRESS is the zero address, so withdraw moves no token.
- Ruled out: The old note's parties, re-read at the block: the stored transit address is 0x6DdBB9F2, with no code and nonce 0; the airdropper is the deployer and owner.
- Ruled out: The airdropper's account itself carries an EIP-7702 delegation; it is not the transit key, and the exit call from it returns true.
- Ruled out: A rated break with nobody migrating: none - the failure needs the transit account to take real code first.
- Ruled out: A second signed path: withdraw is the only function that checks a signature; checkWithdrawal is its only caller of the two recovery helpers.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
