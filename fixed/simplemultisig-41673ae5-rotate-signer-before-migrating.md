---
id: simplemultisig-41673ae5-rotate-signer-before-migrating
format: 2
title: Multisig owners must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless owners move to real code, and three owners can replace the owner set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  name: SimpleMultiSig
  code: verified
  code_url: https://etherscan.io/address/0x41673ae53a2ffb749e9769048a36fa23ce28cf89#code
  copies: 5
  family: cad011668f1837e70740ad945804288b
  upgradeable: 'no'
value:
  usd: 2086
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Replace any owner with setOwners, signed by three owners, before that owner's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  file: SimpleMultiSig.sol
  lines:
  - 82
  - 83
  has: isOwner[recovered]
  says: execute recovers each signature with ecrecover and requires the address to be an owner
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  file: SimpleMultiSig.sol
  line: 72
  has: require(sigR.length == threshold);
  says: execute needs exactly threshold signatures
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  file: SimpleMultiSig.sol
  lines:
  - 65
  - 67
  has: require(msg.sender == address(this));
  says: setOwners replaces the owner set, callable only by the wallet itself through execute
  for:
  - action
  - evidence-2
  - justification
- id: exit
  source: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  file: SimpleMultiSig.sol
  line: 90
  has: 'destination.call{value: value, gas: gasLimit}(data);'
  says: execute is the only function that sends value out; receive only accepts ETH
  for:
  - what
- id: threshold
  call: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  fn: threshold()(uint256)
  is: '3'
  says: three owner signatures are needed
  for:
  - action
  - justification
  - what
- id: slot0
  call: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x020cffda716733a9c7f64b88f305845448873def'
  says: owner 1 of the wallet
  for:
  - what
- id: slot1
  call: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x0d4ab4296d1ae756f0fff71a885285664674221f'
  says: owner 2 of the wallet
  for:
  - what
- id: slot2
  call: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0x1ca6ecaefdd64503ad0d0bdc3892d73980778ec3'
  says: owner 3 of the wallet
  for:
  - what
- id: slot3
  call: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  is: '0x283fb125605ad62937d88ad94582d1d7f3eb9daa'
  says: owner 4 of the wallet
  for:
  - what
- id: slot4
  call: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  fn: ownersArr(uint256)(address)
  args:
  - 4
  is: '0x32bdc15d297c4f63e80970cf8c08649a9e552daf'
  says: owner 5 of the wallet
  for:
  - what
- id: slot5
  call: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  fn: ownersArr(uint256)(address)
  args:
  - 5
  is: '0x65e7045613301263e3a95ef0306dcc443b6b771a'
  says: owner 6 of the wallet
  for:
  - what
- id: slot6
  call: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  fn: ownersArr(uint256)(address)
  args:
  - 6
  is: '0x7f34753c71bc4c25777b670f3fe725fb8c974a4e'
  says: owner 7 of the wallet
  for:
  - what
- id: slot7
  call: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  fn: ownersArr(uint256)(address)
  args:
  - 7
  is: '0xbfbbcedf81257113f4773540a9adeac684641c5c'
  says: owner 8 of the wallet
  for:
  - what
- id: slot8
  call: '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  fn: ownersArr(uint256)(address)
  args:
  - 8
  reverts: true
  says: the wallet has no ninth owner
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x41673ae53a2ffb749e9769048a36fa23ce28cf89'
  is: '1156000000000000000'
  says: the wallet holds 1.156 ETH
  for:
  - what
- id: owner1
  code: '0x020cffda716733a9c7f64b88f305845448873def'
  is: empty
  says: this owner's account has no code
  for:
  - notes
- id: owner2
  code: '0x0d4ab4296d1ae756f0fff71a885285664674221f'
  is: empty
  says: this owner's account has no code
  for:
  - notes
- id: owner3
  code: '0x1ca6ecaefdd64503ad0d0bdc3892d73980778ec3'
  is: empty
  says: this owner's account has no code
  for:
  - notes
- id: owner4
  code: '0x283fb125605ad62937d88ad94582d1d7f3eb9daa'
  is: empty
  says: this owner's account has no code
  for:
  - notes
- id: owner5
  code: '0x32bdc15d297c4f63e80970cf8c08649a9e552daf'
  is: empty
  says: this owner's account has no code
  for:
  - notes
- id: owner6
  code: '0x65e7045613301263e3a95ef0306dcc443b6b771a'
  is: empty
  says: this owner's account has no code
  for:
  - notes
- id: owner7
  code: '0x7f34753c71bc4c25777b670f3fe725fb8c974a4e'
  is: empty
  says: this owner's account has no code
  for:
  - notes
- id: owner8
  code: '0xbfbbcedf81257113f4773540a9adeac684641c5c'
  is: empty
  says: this owner's account has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-41673ae5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SimpleMultiSig variant (verified): execute runs on 3 of 8 owners'' ECDSA signatures (no ERC-1271,
    all gas) and is the only way funds leave; setOwners accepts only the wallet''s own call, which a signed execute
    makes, so owners can be replaced: moved from wallets-fixed-signers to rotate-signer-before-migrating, INFORMATIONAL
    PQ-17, impact funds-locked (if more than five owners migrate before being replaced, its 1.156 ETH stays). No
    owner has code. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that passed: ecrecover with isOwner, exactly threshold signatures, threshold 3 of 8 owners, setOwners only through the wallet itself, 1.156 ETH held and no owner with code. PQ-17 INFORMATIONAL with funds-locked follows the migration-notice rules, and losing six owners (more than five) leaves fewer than three signers."
  claims: "601e8f27de12f51929808aebafeef27fbbcfe1a7d4edd1399d3464bc8580de91"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose if they migrate; execute is open to any caller (executor == msg.sender or 0, SimpleMultiSig.sol:74), so an owner sends the transaction itself and calls the migrated owners' wallets first to vouch for their signatures checked at SimpleMultiSig.sol:82-83; setOwners (65-68) is reachable the same way, and funds leave by a call with a signed gasLimit (line 90), not a 2,300-gas transfer."
related: []
---

## What happens

This multisig sends its funds only when three of its eight owners sign with ECDSA. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. If more than five do so before being replaced, the wallet's 1.156 ETH is locked.

## Evidence

- [execute](https://etherscan.io/address/0x41673ae53a2ffb749e9769048a36fa23ce28cf89#code) recovers each signature with ecrecover and requires the signer to be an owner.
- [setOwners](https://etherscan.io/address/0x41673ae53a2ffb749e9769048a36fa23ce28cf89#code) replaces the owners only through a signed execute.

## Reviewer notes

### Mechanism

execute (lines 71-92) builds an EIP-712 hash, recovers threshold signatures with ecrecover, each strictly increasing and in isOwner, then calls destination with value. setOwners (65-68) is callable only by the wallet itself, so a quorum-signed execute can replace owners and threshold. No other function moves funds. Under EIP-8151 an owner with real code recovers nothing; with 8 owners and threshold 3, losing six owners locks the wallet. At the block none of the eight owners has code.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: ERC-1271: execute has none (lines 82-83).
- Ruled out: fixed signers: setOwners can replace them, so the old issue wallets-fixed-signers does not fit; rotate-signer-before-migrating does.
- Ruled out: direct path: no owner-only function moves funds without signatures (only execute and receive exist).
- Ruled out: fixed gas: ecrecover is the Solidity builtin, all gas.
- Ruled out: Last recoveries in the public table at block 12,833,878; no calls in the 90 days to the block, but the owners are keys that can still sign.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
