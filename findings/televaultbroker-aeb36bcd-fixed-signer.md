---
id: televaultbroker-aeb36bcd-fixed-signer
format: 2
title: Vault owners cannot televault if the fixed appraiser key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Vault owners need the fixed appraiser's ECDSA signature; if that account takes real code, televaulting
  reverts.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  name: TelevaultBroker
  code: verified
  code_url: https://etherscan.io/address/0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new broker with a replaceable appraiser key before the appraiser's account takes real code.
evidence_level: source
checks:
- id: televault-public
  source: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  file: contracts/TelevaultBroker.sol
  lines:
  - 66
  - 69
  has: sAppraisal ) public
  says: televault is a public function
  for:
  - what
- id: appraiser-decl
  source: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  file: contracts/TelevaultBroker.sol
  line: 43
  has: address public approvedAppraiser;
  says: approvedAppraiser is a stored address
  for:
  - notes
- id: appraiser-set
  source: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  file: contracts/TelevaultBroker.sol
  line: 59
  has: approvedAppraiser = _approvedAppraiser;
  says: the constructor sets approvedAppraiser once
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: recover
  source: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  file: contracts/TelevaultBroker.sol
  line: 126
  has: address signer = ecrecover(prefixedHashMessage, _v, _r, _s);
  says: verifyMessage recovers each signature with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  file: contracts/TelevaultBroker.sol
  line: 99
  has: require(signerAttestation == tokenOwner && signerAppraisal == approvedAppraiser, "signers do not match.");
  says: both recovered signers must equal the vault owner and approvedAppraiser
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: sender
  source: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  file: contracts/TelevaultBroker.sol
  line: 85
  has: require(msg.sender == tokenOwner, "Sender not token owner.");
  says: only the vault owner can send televault
  for:
  - justification
  - what
  - whose
- id: tokenowner
  source: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  file: contracts/TelevaultBroker.sol
  line: 80
  has: tokenOwner = IEmblemvaultBellscoin(emblemvaultBELLS).getOwnerOfSerial(serialNumber);
  says: the vault owner is read from the emblem vault for the serial
  for:
  - justification
  - what
  - whose
- id: escrow
  source: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  file: contracts/TelevaultBroker.sol
  line: 132
  has: IERC1155(emblemvaultBELLS).safeTransferFrom(msg.sender, address(this), _tokenId, 1, "");
  says: televault moves the vault from the owner to the broker
  for:
  - whose
- id: mint
  source: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  file: contracts/TelevaultBroker.sol
  line: 157
  has: ITokenERC20(televaultBELLS).mintTo(msg.sender, (issueAmount * 10**18));
  says: televault mints vBELLS to the owner
  for:
  - whose
- id: setvbells
  source: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  file: contracts/TelevaultBroker.sol
  line: 170
  has: televaultBELLS = _vBELLSAddress;
  says: the admin setter changes only televaultBELLS
  for:
  - action
  - evidence-3
  - what
- id: pause-set
  source: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  file: contracts/TelevaultBroker.sol
  line: 164
  has: pausedStatus = _pauseStatus;
  says: the pauser setter changes only pausedStatus
  for:
  - action
  - evidence-3
  - what
- id: no-setter
  selector: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  fn: setApprovedAppraiser(address)
  absent: true
  says: the broker has no setApprovedAppraiser function
  for:
  - action
  - evidence-3
  - what
- id: no-upgrade
  selector: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  fn: upgradeTo(address)
  absent: true
  says: the broker has no upgradeTo function
  for:
  - action
  - evidence-3
  - what
- id: no-upgrade-call
  selector: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the broker has no upgradeToAndCall function
  for:
  - action
  - evidence-3
  - what
- id: no-1271
  selector: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the broker has no ERC-1271 isValidSignature function
  for:
  - what
- id: appraiser
  call: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  fn: approvedAppraiser()(address)
  is: '0x787b109883c9f1def3ebad3bd8ee3409624c4d23'
  says: approvedAppraiser at the block is 0x787b1098...4d23
  for:
  - evidence-2
  - what
- id: paused
  call: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  fn: pausedStatus()(bool)
  is: false
  says: the broker is not paused at the block
  for:
  - evidence-2
  - what
- id: appraiser-code
  code: '0x787b109883c9f1def3ebad3bd8ee3409624c4d23'
  is: empty
  says: the appraiser account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: appraiser-nonce
  nonce: '0x787b109883c9f1def3ebad3bd8ee3409624c4d23'
  is: 31
  says: the appraiser account has sent 31 transactions
  for:
  - evidence-2
- id: appraiser-slot
  storage: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000007'
  is: '0x000000000000000000000000787b109883c9f1def3ebad3bd8ee3409624c4d23'
  says: slot 7 holds the appraiser address at the block
  for:
  - notes
- id: emblem
  call: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  fn: emblemvaultBELLS()(address)
  is: '0x19b094c17f29a16f80be04cdc0c3e274474c7724'
  says: the emblem vault contract the broker reads
  for:
  - notes
- id: vbells
  call: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  fn: televaultBELLS()(address)
  is: '0x38fb3406532398bc3ec391b5ebeb833cc4c89d58'
  says: the vBELLS token the broker mints
  for:
  - notes
- id: exchange
  call: '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  fn: televaultExchange()(address)
  is: '0x60a61d1180bf6d58684052c64284721160a2e253'
  says: the exchange the broker lists vaults on
  for:
  - notes
- id: emblem-code
  code: '0x19b094c17f29a16f80be04cdc0c3e274474c7724'
  is: contract
  says: the emblem vault has code at the block
  for:
  - notes
- id: vbells-code
  code: '0x38fb3406532398bc3ec391b5ebeb833cc4c89d58'
  is: contract
  says: the vBELLS token has code at the block
  for:
  - notes
- id: exchange-code
  code: '0x60a61d1180bf6d58684052c64284721160a2e253'
  is: contract
  says: the exchange has code at the block
  for:
  - notes
- id: minter
  call: '0x38fb3406532398bc3ec391b5ebeb833cc4c89d58'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  is: true
  says: the broker holds MINTER_ROLE on vBELLS at the block
  for:
  - notes
- id: approval
  call: '0x19b094c17f29a16f80be04cdc0c3e274474c7724'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b'
  - '0x60a61d1180bf6d58684052c64284721160a2e253'
  is: true
  says: the broker is approved for the exchange on the emblem vault
  for:
  - notes
- id: listings
  call: '0x60a61d1180bf6d58684052c64284721160a2e253'
  fn: totalListings()(uint256)
  is: 72
  says: the exchange has 72 listings at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aeb36bcd, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TelevaultBroker.televault escrows the caller''s emblem vault, lists it and mints vBELLS only when
    two ECDSA signatures recover to the vault owner and approvedAppraiser; approvedAppraiser is set once in the
    constructor and nothing replaces it. INFORMATIONAL PQ-17 fixed-signer: only an appraiser account that takes
    real code stops televaulting (liveness); vault owners send the call and cannot make that key vouch, so unfixed:
    third-party. Fix: deploy a new broker with a replaceable appraiser key before the appraiser''s account takes
    real code. Author and refuter agree; no correction needed.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: televault requires the fixed appraiser's ECDSA signature; approvedAppraiser is set only in the constructor with no setter or upgrade, and owners who send the call cannot make that key vouch."
  claims: "6d418ab372d064d60b06ba5b9d479af365ac058ccdc64626dd1a55c2ec75a059"
related: []
---

## What happens

Televaulting needs ECDSA signatures from the vault owner and an appraiser key that no function replaces. The owner sends the call and can vouch for its own signature. If the appraiser takes real code, recovery fails and televaulting reverts; the owner cannot make it vouch. The broker is not paused.

## Evidence

- [TelevaultBroker.sol](https://etherscan.io/address/0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b#code) sets approvedAppraiser once in its constructor and checks both recovered signatures against the vault owner and approvedAppraiser.
- [At the block](https://etherscan.io/address/0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b) the broker is not paused, and [the appraiser](https://etherscan.io/address/0x787B109883c9f1DEf3EBAD3bD8eE3409624C4d23) is 0x787B…4d23, an account with no code that has sent 31 transactions.
- [The source](https://etherscan.io/address/0xaeb36bcd1234eed847c6b4f9a243c8d47aaf121b#code) assigns approvedAppraiser only in the constructor; the broker has no setter for it and no upgrade function.

## Reviewer notes

### Mechanism

televault (TelevaultBroker.sol 66-120) is public. It reads tokenOwner and tokenId for serialNumber from emblemvaultBELLS, requires msg.sender == tokenOwner (line 85), builds the message from them and assetId (line 88), and recovers two EIP-191 signatures with verifyMessage (lines 123-128; ecrecover at line 126). It requires signerAttestation == tokenOwner and signerAppraisal == approvedAppraiser (line 99), escrows the vault from msg.sender (line 132), lists it on televaultExchange (136-153) and mints vBELLS to msg.sender (line 157). approvedAppraiser (line 43) is assigned only in the constructor (line 59). The contract's setters write televaultBELLS (setvBELLS, line 170, slot 5) and pausedStatus (pauseBroker, line 164, slot 7 offset 20, preserving the appraiser), besides inherited metadata and roles; none writes the appraiser. The broker is not a proxy and has no upgrade selector. Under EIP-8151 the recovery returns nothing once the appraiser's account has real code, so line 99 fails and televaulting reverts for every vault owner. The owner sends the transaction and can vouch; the appraiser is not the sender and the owner cannot make it vouch. At the block the broker is not paused, approvedAppraiser is 0x787b109883c9f1def3ebad3bd8ee3409624c4d23 with no code and 31 transactions, holds MINTER_ROLE on vBELLS and is approved for the exchange.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verifyMessage calls ecrecover directly (line 126) and the runtime has no isValidSignature selector (no-1271).
- Ruled out: a replacement for approvedAppraiser: the source assigns it only in the constructor (line 59); other setters write televaultBELLS (line 170) and pausedStatus (line 164, slot 7 offset 20, preserving the appraiser); no setter or upgrade selector exists (no-setter, no-upgrade, no-upgrade-call).
- Ruled out: a closed path: pausedStatus() is false; the emblem vault, vBELLS and exchange have code, the broker holds MINTER_ROLE on vBELLS and is approved for the exchange (paused, emblem-code, vbells-code, exchange-code, minter, approval).
- Ruled out: a payout to the appraiser: the vault owner is the caller (line 85) and vBELLS mint to msg.sender (line 157) (sender, escrow, mint).
- Ruled out: the owner's own attestation: the owner sends the call (line 85) and can vouch; the appraiser is not the sender and cannot vouch.
- Ruled out: a fixed gas amount: ecrecover is a Solidity call (line 126), not a low-level call with a fixed gas limit.
- Ruled out: an EIP-7702 delegation at the appraiser: it still recovers under EIP-8151; only real code breaks the check.
- Ruled out: an unused implementation: the deployed TelevaultBroker has its own appraiser and dependencies, copies 1; the exchange has 72 listings at the block (listings).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
