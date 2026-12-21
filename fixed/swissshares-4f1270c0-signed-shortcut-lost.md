---
id: swissshares-4f1270c0-signed-shortcut-lost
format: 2
title: SwissShares holders with real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; direct approve and transfer still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  name: SwissShares
  code: verified
  code_url: https://etherscan.io/address/0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and signed transfers stop for accounts with real code; direct approve and transfer
  keep working.
evidence_level: source
checks:
- id: recover
  source: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  file: contracts/lib/ECRecover.sol
  line: 47
  has: address signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: permit-cmp
  source: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  file: contracts/lib/EIP2612.sol
  line: 54
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: permit requires the recovered address to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-cmp
  source: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  file: contracts/lib/EIP3009.sol
  line: 192
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: signed transfers require the recovered address to be the payer named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  file: contracts/SwissShares.sol
  line: 191
  has: _approve(owner, spender, amount);
  says: a valid permit sets the allowance through the same _approve as approve
  for:
  - what
- id: auth-transfer
  source: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  file: contracts/SwissShares.sol
  line: 183
  has: _transfer(sender, recipient, amount);
  says: a valid signed transfer moves shares through the same _transfer as transfer
  for:
  - what
- id: approve
  source: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 131
  has: _approve(_msgSender(), spender, amount);
  says: a holder can set the same allowance by calling approve directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 112
  has: _transfer(_msgSender(), recipient, amount);
  says: a holder can move its shares by calling transfer directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-guard
  source: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol'
  line: 30
  has: 'require(!paused(), "ERC20Pausable: token transfer while paused");'
  says: every transfer, signed or direct, needs the token unpaused
  for:
  - evidence-2
  - what
- id: whitelist
  source: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  file: contracts/SwissShares.sol
  lines:
  - 145
  - 154
  has: isWalletWhitelisted(to),
  says: a transfer between holders needs both sender and receiver whitelisted
  for:
  - evidence-2
  - what
- id: pause-fn
  source: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  file: contracts/SwissShares.sol
  line: 97
  has: function pauseTransfers() public onlyAdmin whenNotPaused {
  says: an admin can pause transfers
  for:
  - notes
- id: unpause-fn
  source: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  file: contracts/SwissShares.sol
  line: 106
  has: function unPauseTransfers() public onlyAdmin whenPaused {
  says: an admin can unpause transfers
  for:
  - notes
- id: admin-ctor
  source: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  file: contracts/lib/Admin.sol
  line: 15
  has: _addAdmin(_msgSender());
  says: the deployer becomes an admin
  for:
  - notes
- id: sel-permit
  selector: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - evidence-1
- id: sel-twa
  selector: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: transferWithAuthorization is in the deployed code
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  has: 2c4d74fc
  absent: true
  says: nor in the shifted form some compilers emit
  for:
  - notes
- id: no-upgrade
  selector: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: paused
  call: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  fn: totalSupply()(uint256)
  is: 30000000
  says: shares are issued at the block
  for:
  - what
- id: admin
  call: '0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08'
  fn: isAdmin(address)(bool)
  args:
  - '0x2da95ad603d4c23b3efbedb3ed4e7484d26f2fc5'
  is: true
  says: the deployer is an admin at the block
  for:
  - notes
- id: admin-eoa
  code: '0x2da95ad603d4c23b3efbedb3ed4e7484d26f2fc5'
  is: empty
  says: the deployer admin is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4f1270c0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): SwissShares'' permit and signed transfers
    accept only the owner''s or payer''s ECDSA signature; approve and transfer stay. Live (not paused). The refuter
    agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (EIP2612.sol:54) and signed transfers (EIP3009.sol:192) need ecrecover == owner/payer, no 1271; approve/transfer reach the same _approve/_transfer; paused() false at block"
  claims: "005af9bd4bf70e50aff2f3e39ae5b30476101fc838c03ce0c4b563a5b4b03dc3"
related: []
---

## What happens

SwissShares, a whitelisted share token, accepts permits and signed transfers checked with ECDSA only; transfers are not paused. A holder whose account takes real code loses the signed path but keeps direct approve and transfer; an EIP-7702 delegation keeps working.

## Evidence

- [permit and signed transfers](https://etherscan.io/address/0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08#code) recover the signer with ecrecover and require the owner or payer named in the call.
- [approve and transfer](https://etherscan.io/address/0x4f1270c0d1ca109529a4a1a5e1328f8b67123c08#code) stay open by a direct call; transfers also need an unpaused token and whitelisted parties.

## Reviewer notes

### Mechanism

permit (EIP2612.sol 34-59) and transferWithAuthorization / receiveWithAuthorization (EIP3009.sol 65-130, 166-200) hash the message under the token's EIP-712 domain and call EIP712.recover, which calls ecrecover (ECRecover.sol 47) and requires a non-zero result. The result must equal the owner (EIP2612.sol 54) or the payer (EIP3009.sol 192). No ERC-1271 call exists. permit then calls _approve (SwissShares.sol 191), which has no pause or whitelist check: it is live whenever a holder signs. The signed transfers call _transfer (SwissShares.sol 183), whose hook requires the token unpaused (ERC20Pausable.sol 30), an amount of 1 to 30,000,000 and both parties whitelisted (SwissShares.sol 145-154), plus the time window and unused nonce (EIP3009.sol 178-180). At the block the token is not paused, so the signed transfers are live for whitelisted holders. Admins can pause and unpause (SwissShares.sol 97, 106); the deployer was made an admin (Admin.sol 15), is still one at the block and has no code. The direct twins are approve (ERC20.sol 130-133) and transfer (ERC20.sol 111-114), which reach the same _approve and _transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: no isValidSignature selector in the runtime code, in either form, and none in the source.
- Ruled out: a proxy or an upgrade: the contract sets itself up in its constructor and has no upgradeTo selector.
- Ruled out: cancelAuthorization has no direct twin, but a migrated holder's pending authorizations stop recovering anyway, so nothing is lost by it.
- Ruled out: a fixed gas amount to the precompile: ecrecover is called through Solidity's builtin with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
