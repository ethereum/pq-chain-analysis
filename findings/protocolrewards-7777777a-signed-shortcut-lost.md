---
id: protocolrewards-7777777a-signed-shortcut-lost
format: 2
title: Reward holders whose accounts take real code lose withdrawal by signature
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed withdrawal; a direct withdraw
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7777777a456ff23d9b6851184472c08fbda73e32'
  name: ProtocolRewards
  code: verified
  code_url: https://etherscan.io/address/0x7777777a456ff23d9b6851184472c08fbda73e32#code
  copies: 2
  family: 52bce56aa467fd7de9fffc56ed637a74
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell reward holders to withdraw with a direct call, not a signature, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x7777777a456ff23d9b6851184472c08fbda73e32'
  file: src/ProtocolRewards.sol
  line: 190
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: withdrawWithSig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x7777777a456ff23d9b6851184472c08fbda73e32'
  file: src/ProtocolRewards.sol
  lines:
  - 192
  - 194
  has: if (recoveredAddress == address(0) || recoveredAddress != from) {
  says: the signed withdrawal reverts unless the recovered address is the named holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x7777777a456ff23d9b6851184472c08fbda73e32'
  file: src/ProtocolRewards.sol
  lines:
  - 151
  - 167
  has: address owner = msg.sender;
  says: withdraw pays out the caller's own balance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: credit
  source: '0x7777777a456ff23d9b6851184472c08fbda73e32'
  file: src/ProtocolRewards.sol
  lines:
  - 31
  - 39
  has: balanceOf[to] += msg.value;
  says: deposits are credited as ETH balances of recipients
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7777777a456ff23d9b6851184472c08fbda73e32'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
- id: allgas
  bytecode: '0x7777777a456ff23d9b6851184472c08fbda73e32'
  has: 60015afa
  says: the recovery is a STATICCALL to the precompile with all remaining gas
  for:
  - notes
- id: no1271
  selector: '0x7777777a456ff23d9b6851184472c08fbda73e32'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract does not ask signers through ERC-1271
  for:
  - notes
- id: no-owner
  selector: '0x7777777a456ff23d9b6851184472c08fbda73e32'
  fn: owner()
  absent: true
  says: the contract has no owner function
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
- who: r-7777777a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: ProtocolRewards copy, withdrawWithSig uses raw ecrecover (line 190, 192-194), withdraw
    open (151-167); holds 0 ETH. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: protocolrewards-7777777a-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "5c49e5ba0e5db3353d8687dda7f8994a06c7e02e04c8dbdbb2dbf41d8581fd42"
related: []
---

## What happens

ProtocolRewards keeps ETH balances for reward recipients and pays them out by a direct withdraw or a withdrawal the holder signs with ECDSA. A holder whose account takes real code loses the signed withdrawal; the direct withdraw and an EIP-7702 delegation keep working. It holds no ETH now.

## Evidence

- [withdrawWithSig](https://etherscan.io/address/0x7777777a456ff23d9b6851184472c08fbda73e32#code) recovers the signer with ecrecover and reverts unless it equals the holder named in the call.
- [withdraw](https://etherscan.io/address/0x7777777a456ff23d9b6851184472c08fbda73e32#code) pays the caller's own balance and takes no signature.

## Reviewer notes

### Mechanism

withdrawWithSig (lines 177-209) checks only the deadline (line 178), builds the EIP-712 digest with the holder's nonce (line 185), recovers the signer with ecrecover (line 190) and reverts with INVALID_SIGNATURE when the result is zero or differs from `from` (line 192); it then debits balanceOf[from] and sends ETH to `to`. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so the call reverts. withdraw (lines 151-167) debits msg.sender's balance and sends to `to` with no signature, so a holder with code still withdraws by calling it from its account. There is no owner, pause or role on either path. The recovery is Solidity's built-in ecrecover, a STATICCALL to the precompile with all remaining gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the code calls the precompile with PUSH1 1, GAS, STATICCALL (all remaining gas), so the higher EIP-8151 price breaks nothing by itself.
- Ruled out: an ERC-1271 path for holders with code: the code has no isValidSignature selector and withdrawWithSig compares only the ecrecover result.
- Ruled out: an admin path that moves funds: the code has no owner() function and no upgrade function; the only exits are withdraw and withdrawWithSig.
- Ruled out: the signed path closed for good: there is no pause or role; only the deadline and nonce in the signed message gate it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
