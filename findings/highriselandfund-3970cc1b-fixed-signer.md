---
id: highriselandfund-3970cc1b-fixed-signer
format: 2
title: 'Highrise land sale: its fixed signer must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: If the owner key takes real code, buyers lose the mint and can't make it vouch; nothing replaces
  it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  name: HighriseLandFund
  code: verified
  code_url: https://etherscan.io/address/0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2dbebacffb8ea95b3b0befa3eaf1365e0e6bd499'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the owner's account free of real code, or deploy a replacement sale with a new signer first.
evidence_level: source
checks:
- id: verify
  source: '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  file: HighriseLandFund.sol
  line: 52
  has: require(_verify(keccak256(data), signature, owner));
  says: fund requires a signature by the owner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  file: HighriseLandFund.sol
  line: 96
  has: return data.recover(signature) == account;
  says: the signature is recovered with ECDSA and compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  file: HighriseLandFund.sol
  line: 22
  has: address public immutable owner;
  says: the owner is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-once
  source: '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  file: HighriseLandFund.sol
  line: 34
  has: owner = msg.sender;
  says: the owner is set in the constructor to the deployer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: anyone
  source: '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  file: HighriseLandFund.sol
  lines:
  - 53
  - 56
  has: (uint256 tokenId, uint256 expiry, uint256 cost) = abi.decode(
  says: the signed data holds token, expiry and cost, not the buyer, so the buyer sends the call
  for:
  - justification
  - what
- id: mint
  source: '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  file: HighriseLandFund.sol
  line: 60
  has: IHighriseLand(landContract).mint(msg.sender, tokenId);
  says: a passing call mints the land token to the caller
  for:
  - what
- id: withdraw
  source: '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  file: HighriseLandFund.sol
  lines:
  - 87
  - 88
  has: Address.sendValue(payable(msg.sender), address(this).balance);
  says: the ETH paid for land goes only to the owner, the operator
  for:
  - whose
- id: no-1271
  bytecode: '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  fn: owner()(address)
  is: '0x2dbebacffb8ea95b3b0befa3eaf1365e0e6bd499'
  says: the owner and signer at the block
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0x2dbebacffb8ea95b3b0befa3eaf1365e0e6bd499'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-2
  - what
- id: state
  call: '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  fn: fundState()(uint8)
  is: '0'
  says: funding is ENABLED at the block
  for:
  - evidence-3
  - what
- id: land
  call: '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  fn: landContract()(address)
  is: '0x29bd3c8d15ed2e3aa7a398ada2937d8113886ab8'
  says: the land token this sale mints
  for:
  - evidence-3
- id: role
  call: '0x29bd3c8d15ed2e3aa7a398ada2937d8113886ab8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0'
  is: 'true'
  says: the land token grants this sale MINTER_ROLE at the block
  for:
  - evidence-3
  - what
- id: land-name
  call: '0x29bd3c8d15ed2e3aa7a398ada2937d8113886ab8'
  fn: name()(string)
  is: TEST Highrise LAND
  says: the land token's name
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3970cc1b, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HighriseLandFund mints land only on a reservation its immutable owner signed. Buyers send it and
    cannot make the owner vouch: third-party, INFORMATIONAL, since a refused call returns the ETH. The land token
    is named TEST, but the sale is enabled and holds the minter role. The refuter agrees and read that the owner
    can give a replacement sale that role.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fund requires the reservation to recover to the immutable owner; the buyer sends it; fundState is enabled and the land token grants this sale the minter role"
  claims: "dd9bb70c03588a17e95b688dce95b49fd351e39e90247f67c53b6081d35a39f0"
related: []
---

## What happens

This sale mints land to anyone who pays the price in a reservation signed with ECDSA by its owner, a key fixed at deployment. It is enabled and may mint at the block. If the owner's account takes real code, buyers can't make it vouch and are refused; an EIP-7702 delegation still works.

## Evidence

- [fund](https://sourcify.dev/#/lookup/0x3970cc1b6c8f40e31eaa18b543cc9fa40133d4a0) recovers the reservation's signature with ECDSA and accepts only the owner set at deployment; the code never asks that account.
- The owner at the block is [0x2dbe…d499](https://etherscan.io/address/0x2dbebacffb8ea95b3b0befa3eaf1365e0e6bd499), an account without code.
- Funding is enabled and the [land token](https://etherscan.io/address/0x29bd3c8d15ed2e3aa7a398ada2937d8113886ab8), named TEST Highrise LAND, lets this sale mint.

## Reviewer notes

### Mechanism

fund (HighriseLandFund.sol, lines 47-62) requires _verify(keccak256(data), signature, owner) on line 52; _verify recovers with OpenZeppelin ECDSA and compares with the owner (line 96). owner is immutable (line 22), written only in the constructor as msg.sender (line 34). The signed data holds tokenId, expiry and cost, not the buyer, so any caller who pays the cost mints the token to itself (lines 53-60). Under EIP-8151 a recovery of an account with real code returns nothing, so the owner's reservations are refused once it migrates; a delegated account still recovers. Under the amended text only the owner's own code could vouch, and buyers send fund and lose the mint: third-party. The owner's direct functions (enable, disable, withdraw, lines 69-89) check msg.sender only and keep working; withdraw uses Address.sendValue with all gas. fundState is 0 (ENABLED) at the block and the land token grants this address MINTER_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: neither isValidSignature selector is in the runtime code, and _verify has no such branch (line 96).
- Ruled out: a setter for the signer: owner is immutable and the source has no other write (lines 22, 34).
- Ruled out: a closed path: fundState() is 0 (ENABLED) and hasRole(MINTER_ROLE, this address) is true on the land token at the block.
- Ruled out: a voucher another party relied on before (PQ-15): the buyer pays in the same call that checks the signature, and a refusal reverts the payment.
- Ruled out: a failure with nobody migrating: the recovery goes through OpenZeppelin ECDSA with all gas; no fixed gas amount.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
