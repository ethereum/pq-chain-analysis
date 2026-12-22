---
id: contract-bacbb8ad-fixed-signer
format: 2
title: NFT mint stops for buyers if its fixed voucher signer takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Fixed voucher key: if its account takes real code, buyers'' mints revert; no function or upgrade
  replaces it.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  code: bytecode
  code_url: https://etherscan.io/address/0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x253bbd665a89def23be9d9cd283a6cb901ff4467'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the voucher key's account free of real code while minting is open, or move the sale to a contract whose
  signer can be replaced.
evidence_level: bytecode
checks:
- id: signer-cmp
  bytecode: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  has: 734aea7b69abb482e34bdd1d8c7a6b8dca44f6577573ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610a0c57
  says: mint compares the recovered signer with the constant 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775 and continues
    only on a match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  has: 600060018787878760405160008152602001604052604051611ed59493929190613405565b6020604051602081039080840390855afa158015611ef757
  says: the recovery zeroes its output word and calls precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: price
  bytecode: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  has: 5b6108578551669fdf42f6e4800061180390919063ffffffff16565b34101561089957
  says: mint requires msg.value of at least the count times 0.045 ETH
  for:
  - evidence-3
  - what
- id: payout
  bytecode: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  has: 610b3273d17237307b93b104c50d6f83cf1e2db99f7a348a826118cd565b505b610b5273253bbd665a89def23be9d9cd283a6cb901ff4467826118cd56
  says: mint sends the payment on to the constants 0xd17237307b93b104c50d6f83cf1e2db99f7a348a and 0x253bbd665a89def23be9d9cd283a6cb901ff4467
  for:
  - evidence-3
  - whose
- id: counter-use
  bytecode: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  has: 84516108a56007611819565b6108af919061391d565b600a541015
  says: mint checks the count plus the counter in slot 7 against maxSupply in slot 10
  for:
  - what
- id: counter
  storage: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the token counter is 0 at the block
  for:
  - what
- id: max-supply
  storage: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  slot: '0xa'
  is: '0x00000000000000000000000000000000000000000000000000000000000007d0'
  says: maxSupply is 2,000 at the block
  for:
  - action
- id: owner-of
  call: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  reverts_with: 'ERC721: owner query for nonexistent token'
  says: token 1 does not exist at the block
  for:
  - what
- id: name
  call: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  fn: name()(string)
  is: Kanga Chads
  says: the collection's name is Kanga Chads
  for:
  - what
- id: owner
  call: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  fn: owner()(address)
  is: '0x253bbd665a89def23be9d9cd283a6cb901ff4467'
  says: the owner is 0x253bbd665a89def23be9d9cd283a6cb901ff4467, the payout constant
  for:
  - evidence-3
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: signer-code
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: 0
  says: the signer account has sent no transaction
  for:
  - evidence-2
- id: no-upgrade
  selector: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - evidence-1
  - justification
- id: no-upgrade-call
  selector: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - evidence-1
  - justification
- id: no-set-signer
  selector: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - action
- id: no-1271
  bytecode: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 selector
  for:
  - notes
- id: mint-sel
  selector: '0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2'
  fn: mint(address,string[],uint256,uint8,bytes32,bytes32)
  says: the code has the signed mint function
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouches; a delegation still
    recovers
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bacbb8ad, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kanga Chads (unverified): the only mint compares the recovered address with a constant key 0x4aea7b69
    (no setter, no upgrade, no ERC-1271); buyers send the voucher; nothing minted, maxSupply 2,000, 0 ETH held,
    each mint paid straight to the owner and a 5% address (whose operator). PQ-17 INFORMATIONAL with unfixed: third-party
    under the owner''s PQ-17 ruling of 2026-12-19. Kept a candidate: bytecode evidence only. Refuter agrees; no
    corrections.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Kanga Chads (unverified): the only mint compares the recovered address with a constant key 0x4aea7b69 (no setter, no upgrade, no ERC-1271); buyers send"
  claims: "262c885cae0fcb1fb4caa6053e6f8d15edc5dab5637dd7349c5d63738839cc0d"
related: []
---

## What happens

This Kanga Chads NFT sale mints only with a voucher signed by one key fixed in its code; buyers send the paid mint call. If that key's account takes real code, recovery fails and minting stops; buyers cannot make it vouch. An EIP-7702 delegation keeps working. No token has been minted at the block.

## Evidence

- [The code](https://etherscan.io/address/0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2#code) compares the recovered voucher signer with the constant 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775 and has no upgrade.
- [The signer](https://etherscan.io/address/0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775) has no code and has sent no transaction at the block.
- [The code](https://etherscan.io/address/0xbacbb8ad1a0e1ceb82f4a2e73a36b55c683a34b2#code) charges 0.045 ETH per token and pays it on to two fixed addresses, one of them the owner.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. mint(address,string[],uint256,uint8,bytes32,bytes32) (0x3f288cb8) requires msg.value >= count x 0.045 ETH, count plus the token counter (slot 7) <= maxSupply (slot 10), and count > 0. It hashes the arguments, adds the EIP-191 prefix and recovers with OpenZeppelin ECDSA: the output word is zeroed, the precompile 0x01 gets all remaining gas, and a zero result reverts. The recovered address must equal the PUSH20 constant 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775, else it reverts. A time check on a signed argument follows, then one token is minted per string, each incrementing slot 7. msg.value is then sent on with sendValue: 5 percent to the constant 0xd17237307b93b104c50d6f83cf1e2db99f7a348a and the rest to the constant 0x253bbd665a89def23be9d9cd283a6cb901ff4467, today's owner. mint has no caller gate, so any buyer sends it with a voucher. Under EIP-8151 a signer account with real code recovers nothing unless its own code vouches in that transaction; the buyer cannot make it do so. The signer is a code constant; the selectors are ERC-721, owner/transfer/renounceOwnership, setMaxSupply, revealCollection, mint and signatureSignerMint (a view), none of which replaces it, and the code has no DELEGATECALL or upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds no isValidSignature selector, and its only calls are the payout, the ERC-721 receiver hook and the ecrecover precompile.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all remaining gas.
- Ruled out: a direct mint without a signature: no owner or public mint function besides mint exists in the selector table.
- Ruled out: a closed path: maxSupply is 2,000 and the counter is 0 at the block, and no pause flag guards mint; the owner can still change maxSupply.
- Ruled out: funds held: the contract holds 0 ETH at the block, because mint pays out at once; tokens other than ETH were not read.
- Ruled out: an empty answer taken as a match: the output word is zeroed before the call and a zero signer reverts.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
