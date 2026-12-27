---
id: terrax-489ec445-fixed-signer
format: 2
title: 'TerraX deposits lock if its deployer key''s account takes real code'
status: confirmed
severity: CRITICAL
justification: 'Depositors need the fixed key''s signature to withdraw; they can''t make it vouch, and nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x489ec44529d64becac0805436f3e43cdd53739cb'
  name: TerraX
  code: verified
  code_url: https://etherscan.io/address/0x489ec44529d64becac0805436f3e43cdd53739cb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf395b27cbb9af5a38f59b47c2f799920057aa2a4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: funds-locked
unfixed: third-party
action: 'Before the signing key''s account takes real code, give every depositor a withdrawal signature or return the TITANX.'
evidence_level: source
checks:
- id: recover
  source: '0x489ec44529d64becac0805436f3e43cdd53739cb'
  file: contracts/TerraX.sol
  line: 307
  has: address signer = ethSignedMessageHash.recover(signature);
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x489ec44529d64becac0805436f3e43cdd53739cb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x489ec44529d64becac0805436f3e43cdd53739cb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x489ec44529d64becac0805436f3e43cdd53739cb'
  file: contracts/TerraX.sol
  line: 308
  has: require(s_owner == signer, "Invalid signature - Invalid Withdrawal");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x489ec44529d64becac0805436f3e43cdd53739cb'
  file: contracts/TerraX.sol
  line: 49
  has: s_owner = msg.sender;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xf395b27cbb9af5a38f59b47c2f799920057aa2a4'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0xe8117738028bed2da58f5ec72d9deb0917969eb9f84124b578d1047e973e28eb'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0x489ec44529d64becac0805436f3e43cdd53739cb'
  file: 'contracts/TerraX.sol'
  line: 300
  has: 'abi.encodePacked(msg.sender, amount, nonce)'
  says: 'the signed hash names the caller, so the depositor sends the withdrawal'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: pays-out
  source: '0x489ec44529d64becac0805436f3e43cdd53739cb'
  file: 'contracts/TerraX.sol'
  line: 325
  has: 'titanxToken.transfer(msg.sender, netDeposit)'
  says: 'withdraw pays TITANX to the caller'
  for:
  - what
  - evidence-1
- id: match-eth
  source: '0x489ec44529d64becac0805436f3e43cdd53739cb'
  file: 'contracts/TerraX.sol'
  line: 363
  has: 'require(s_owner == signer, "Invalid signature - Invalid Withdrawal");'
  says: 'withdrawEth has the same check'
  for:
  - what
  - evidence-1
- id: deposit
  source: '0x489ec44529d64becac0805436f3e43cdd53739cb'
  file: 'contracts/TerraX.sol'
  lines: [82, 85]
  has: 'titanxToken.transferFrom(msg.sender, address(this), amount)'
  says: 'deposit pulls the TITANX from the depositor and credits it'
  for:
  - what
  - whose
- id: held
  call: '0xf19308f923582a6f7c465e5ce7a9dc1bec6665b1'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x489ec44529d64becac0805436f3e43cdd53739cb'
  is: '49886125301091873937584787'
  says: 'the contract holds about 49.9 million TITANX'
  for:
  - what
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and withdrawEth are the only exits for 49.9M TITANX, and both need the constructor-set s_owner; depositors send and lose: funds-locked"
  claims: "2fd744ec2598c1e93f17fd66d88138656cf9461cb6714b9fd10ed40acd0d03fd"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "d9b1c23a9efe05eaac7d9d9dde72887bbe23b492bb7549af590134d6690441c6"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks and header facts re-ran ok, no other card covers this issue; the owner's functions move no tokens and the signer is fixed at deployment: CRITICAL by R3/R4."
  claims: "d9b1c23a9efe05eaac7d9d9dde72887bbe23b492bb7549af590134d6690441c6"
related: []
---

## What happens

TerraX takes deposits, holds them as TITANX and pays them out only on a signature of its deployer's key, which no function replaces. If that key's account takes real code, every withdrawal fails and the TITANX stays locked. Depositors send the withdrawal and can't make the key vouch.

## Evidence

- [withdraw and withdrawEth](https://etherscan.io/address/0x489ec44529d64becac0805436f3e43cdd53739cb#code) are the only ways TITANX leaves; both recover a signature with ECDSA and require it to be the deployer's.
- The signer is written [at deployment](https://etherscan.io/address/0x489ec44529d64becac0805436f3e43cdd53739cb#code); no function writes it afterwards, and the code never asks that account.
- The contract [holds 49.9 million TITANX](https://etherscan.io/token/0xf19308f923582a6f7c465e5ce7a9dc1bec6665b1?a=0x489ec44529d64becac0805436f3e43cdd53739cb) at the block, and the signer has no code.

## Reviewer notes

### Mechanism

withdraw (contracts/TerraX.sol 294-339) and withdrawEth (349-387) hash msg.sender, the amount and a nonce, recover the signer with OpenZeppelin ECDSA (307, 362) and require it to equal s_owner (308, 363), set to the deployer in the constructor (49) and written nowhere else. They pay TITANX, or ETH from selling it, to msg.sender. deposit (73-102) pulls TITANX, or swaps another token or ETH into it, and credits the sender. No other function sends TITANX out: the owner's calls set the whitelist and the pool fee. No proxy, no delegatecall. Under EIP-8151 ecrecover returns nothing for an account with real code, so both calls revert; an EIP-7702 delegation still recovers. The depositor sends the call and the contract never calls the signer, so its code cannot run first and vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: another way out: TITANX leaves only in withdraw and withdrawEth; the owner's functions move no tokens.
- Value: TITANX is not a priced token here, so `usd` is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: depositors lose and cannot make the key vouch, and no direct call replaces it.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
