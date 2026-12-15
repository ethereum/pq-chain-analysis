---
id: kingdomwarriorseverlight-b009c64b-rotate-signer-before-migrating
format: 2
title: Withdraw signing key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A notice: the stored signing account must be replaced before it takes real code; a replace function
  exists.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb009c64bdd73ae4a2f32b16f5319a4597303f808'
  name: KingdomWarriorsEverlight
  code: verified
  code_url: https://etherscan.io/address/0xb009c64bdd73ae4a2f32b16f5319a4597303f808#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc5009afed2d6da219538ad165998f63b553185b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the access authority with setAccessAuthority before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xb009c64bdd73ae4a2f32b16f5319a4597303f808'
  file: contracts/ERC20Version/KingdomWarriorsStaking.sol
  line: 886
  has: contract KingdomWarriorsEverlight is
  says: the contract's declared name
  for:
  - name
- id: withdraw
  source: '0xb009c64bdd73ae4a2f32b16f5319a4597303f808'
  file: contracts/ERC20Version/KingdomWarriorsStaking.sol
  line: 1037
  has: function withdraw(
  says: withdraw is public and calls the signed path
  for:
  - evidence-1
  - what
- id: gate
  source: '0xb009c64bdd73ae4a2f32b16f5319a4597303f808'
  file: contracts/ERC20Version/KingdomWarriorsStaking.sol
  line: 1058
  has: require(isWithdrawAuthorised(id, numberOfTokens, signature), "Unauthorised token withdraw");
  says: the signed gate of the withdraw path
  for:
  - evidence-1
- id: recover
  source: '0xb009c64bdd73ae4a2f32b16f5319a4597303f808'
  file: contracts/ERC20Version/KingdomWarriorsStaking.sol
  line: 1030
  has: return accessAuthority == ECDSA.recover(messageHash, signature);
  says: the stored access authority is compared with the ECDSA-recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xb009c64bdd73ae4a2f32b16f5319a4597303f808'
  file: contracts/ERC20Version/KingdomWarriorsStaking.sol
  line: 1061
  has: _mint(msg.sender, totalTokens);
  says: a valid withdraw mints to the caller
  for:
  - what
- id: capline
  source: '0xb009c64bdd73ae4a2f32b16f5319a4597303f808'
  file: contracts/ERC20Version/KingdomWarriorsStaking.sol
  line: 1056
  has: require(totalSupply() + totalTokens <= maxSupply, "Max supply reached");
  says: withdraw requires supply plus the amount to stay within max supply
  for:
  - evidence-2
- id: setter
  source: '0xb009c64bdd73ae4a2f32b16f5319a4597303f808'
  file: contracts/ERC20Version/KingdomWarriorsStaking.sol
  line: 1066
  has: function setAccessAuthority(address addr) external onlyOwner {
  says: setAccessAuthority replaces the access authority and is owner-only
  for:
  - action
  - justification
  - what
- id: modifier
  source: '0xb009c64bdd73ae4a2f32b16f5319a4597303f808'
  file: contracts/ERC20Version/KingdomWarriorsStaking.sol
  line: 340
  has: 'require(_owner == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner compares the stored owner with the caller
  for:
  - notes
- id: owner
  call: '0xb009c64bdd73ae4a2f32b16f5319a4597303f808'
  fn: owner()(address)
  is: '0xc5009afed2d6da219538ad165998f63b553185b1'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownereoa
  code: '0xc5009afed2d6da219538ad165998f63b553185b1'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
- id: auth
  storage: '0xb009c64bdd73ae4a2f32b16f5319a4597303f808'
  slot: '0xa'
  is: '0x000000000000000000000000840f44e23194c6e1fbb29a9cb802526eaef90bd6'
  says: slot 10 holds the access authority account
  for:
  - evidence-2
  - what
- id: authcode
  code: '0x840f44e23194c6e1fbb29a9cb802526eaef90bd6'
  is: empty
  says: the access authority account holds no code at the block
  for:
  - evidence-2
- id: authnonce
  nonce: '0x840f44e23194c6e1fbb29a9cb802526eaef90bd6'
  is: 0
  says: the access authority account has sent no transaction at the block
  for:
  - evidence-2
- id: supply
  call: '0xb009c64bdd73ae4a2f32b16f5319a4597303f808'
  fn: totalSupply()(uint256)
  is: 71024900000000000000000000
  says: total supply at the block
  for:
  - evidence-2
- id: maxsupply
  storage: '0xb009c64bdd73ae4a2f32b16f5319a4597303f808'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000001431e0fae6d7217caa0000000'
  says: slot 5 holds the max supply, 1e29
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
- who: r-0xb009c64b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A notice: the stored signing account must be replaced before it takes real
    code; a replace function exists.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 1030, 1052-1061 and 1066 show withdraw mints to the caller only on ECDSA == accessAuthority, owner can set it; slot 10 EOA, supply below max read."
  claims: "9d1fc74575378b1ced786bbc9ab5943368070ee8f397fd46ad1d5960c94ff2ea"
related: []
---

## What happens

withdraw mints tokens to the caller when a signature recovers by ECDSA to the stored access authority. If that account takes real code, its signatures stop recovering, so setAccessAuthority must replace it first.

## Evidence

- [withdraw](https://etherscan.io/address/0xb009c64bdd73ae4a2f32b16f5319a4597303f808#code) requires isWithdrawAuthorised, which compares the stored access authority with the recovered signer.
- [The access authority account](https://etherscan.io/address/0x840f44e23194c6e1fbb29a9cb802526eaef90bd6) holds no code and has sent no transaction; supply is below the max supply.

## Reviewer notes

### Mechanism

withdraw (withdraw check) reaches internalWithdraw, whose gate check requires isWithdrawAuthorised; recover shows the compare with ECDSA.recover; mint shows the mint. setter and owner show who may replace the authority.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Path state read: supply and max supply (supply, maxsupply, capline); the signer slot (auth) and its account (authcode, authnonce).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
