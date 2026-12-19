---
id: fundingvault-e3f5cf13-sender-gas-limits
format: 2
title: Vault transfers sent with tight, unpadded gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Transfers sent with tight limits estimated before activation run out of gas; padded limits and new
  estimates do not.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  name: FundingVault
  code: verified
  code_url: https://etherscan.io/address/0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x734ec6a0791a1b84a9208faae6187ed81d3597b8'
value:
  usd: 43940
  whose: users
  basis: held
activity:
  txs_90d: 403
impact: liveness
action: Senders of transferToTradingVault, or the app that builds their transactions, re-estimate gas after EIP-8151
  activates or pad tight limits.
evidence_level: executed
checks:
- id: sig
  source: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  file: contracts/core/FundingVault.sol
  lines:
  - 81
  - 92
  has: checkTransferSignature(
  says: transferToTradingVault requires checkTransferSignature to pass before moving tokens
  for:
  - evidence-1
  - what
- id: debit
  source: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  file: contracts/core/FundingVault.sol
  lines:
  - 95
  - 96
  has: balanceOf[token][msg.sender] -= amount;
  says: the signed amount is debited from the caller's own vault balance and sent to tradingAddress
  for:
  - what
- id: isadmin
  source: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  file: contracts/core/FundingVault.sol
  lines:
  - 244
  - 255
  has: admin.isAdmin(
  says: the recovered signer must be an admin in the admin contract
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  file: contracts/core/FundingVault.sol
  line: 279
  has: return messageHash.recover(signature);
  says: the signer is recovered from the signed transfer hash with ECDSA
  for:
  - evidence-1
  - what
- id: ecr
  source: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: rec-gas
  bytecode: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  has: 6020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 given all remaining gas
  for:
  - action
  - justification
  - what
- id: admin
  call: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  fn: admin()(address)
  is: '0x734ec6a0791a1b84a9208faae6187ed81d3597b8'
  says: the vault's admin contract is 0x734ec6a0...97b8
  for:
  - what
- id: signer-admin
  call: '0x734ec6a0791a1b84a9208faae6187ed81d3597b8'
  fn: isAdmin(address)(bool)
  args:
  - '0x262f0bfbc20ffbb1df9511015e887078419e4c7c'
  is: true
  says: the signer recovered in the window's transfers is an admin
  for:
  - what
- id: tx
  tx: '0xe90c4c4389af46244cf67cbfc57019e8eaa191a57d6dd6706c19e0e44b3e20df'
  to: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  ok: true
  says: the replayed transfer is a successful call to this vault
  for:
  - action
  - evidence-2
  - what
- id: r-today
  replay: '0xe90c4c4389af46244cf67cbfc57019e8eaa191a57d6dd6706c19e0e44b3e20df'
  run: today
  ok: true
  says: the transfer succeeds replayed as sent today
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0xe90c4c4389af46244cf67cbfc57019e8eaa191a57d6dd6706c19e0e44b3e20df'
  run: eip8151
  ok: false
  says: the same transfer fails under EIP-8151 at its sender's gas limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  file: contracts/core/FundingVault.sol
  lines:
  - 62
  - 68
  has: balanceOf[token][msg.sender] += amount;
  says: deposit credits the depositing user's balance in the vault
  for:
  - whose
- id: withdraw
  source: '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  file: contracts/core/FundingVault.sol
  lines:
  - 150
  - 158
  has: IERC20(token).safeTransfer(msg.sender, amount);
  says: users withdraw their own credited balance
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1'
  is: 43983395486
  says: the vault holds 43,983.395486 USDT
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e3f5cf13-2, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: FundingVault: transferToTradingVault sends the signed amount from the caller''s own vault balance
    after recovering an admin''s signature (admin list 0x734e...97b8) with no fixed gas. Tight unpadded limits fail:
    0xe90c... (limit 132,448, 121,956 used after at least 7,600 refunds, ~2,892 spare < 3,100) and four similar
    by 0xc9cf...749e; its replay reverts under EIP-8151. Padded transfers (~198,700) pass. Senders set the limit.
    LOW PQ-18, liveness, users, candidate (no more-gas run). First refuter objected (title scope, what-1 wording,
    action addressee); the author redid; the same refuter agreed.'
related: []
---

## What happens

transferToTradingVault sends the signed amount from the caller's own vault balance if an admin of 0x734ec6a0...97b8 signed it; the recovery is called with all remaining gas, so the code fixes no amount. Under EIP-8151 a real transfer with a tight, unpadded limit runs out of gas; it succeeds today.

## Evidence

- [transferToTradingVault](https://etherscan.io/address/0xe3f5cf1313dfe3c2827604a187677c34c7ed9aa1#code) checks an admin's signature, recovered with ecrecover, before it moves the tokens.
- [A real transfer](https://etherscan.io/tx/0xe90c4c4389af46244cf67cbfc57019e8eaa191a57d6dd6706c19e0e44b3e20df) fails replayed under EIP-8151 at its sender's gas limit.

## Reviewer notes

### Mechanism

transferToTradingVault (FundingVault.sol, lines 70-99) requires checkTransferSignature (lines 235-256): getTransferSigner hashes the transfer with the vault's address, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 139), and asks the admin contract 0x734ec6a0791a1b84a9208faae6187ed81d3597b8 isAdmin on it; it then debits the caller's balance by the signed amount and sends it to tradingAddress. The recovery is a STATICCALL to address 1 called with all remaining gas (the EVM forwards all but 1/64), so the code fixes no gas amount. Transaction 0xe90c...20df (block 26,371,025), sent by 0x6635ecb2...aae1 with a limit of 132,448 and 121,956 used after refunds, succeeds replayed today and runs out of gas under EIP-8151 as sent. That more gas fixes it rests on the code forwarding all gas: the dossier has no eip8151_more_gas run. The 10 TransferredToTradingVault logs in blocks 26,371,025-26,436,034: five carry tight limits (0xe90c...20df, and 0x0a42cf63, 0x07b8dbac, 0x2e5a29e9, 0x577e73de from 0xc9cf0e76...749e at 132,473 with 121,980 used); four carry 198,243-198,709 (0xd10f901b, 0x6607f606, 0x98f8cc5f, 0xf7d10725, 121,956-126,768 used); 0x3346a83e calls depositAndTransferToTradingVault with 266,923 for 224,417 used. Only the tight, unpadded limits are at risk.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only recovery is a STATICCALL to address 1 given all remaining gas (GAS before STATICCALL).
- Ruled out: a bundled step checking the same signer: 0xe90c...20df is its sender's direct call of transferToTradingVault on this vault; the function checks one signature, the admin's, and otherwise calls only isAdmin on 0x734ec6a0...97b8 and the token's transfer.
- Ruled out: a lasting stop or every transfer: the five tight limits sit about 10,500 above gasUsed, before refunds are counted; four transfers padded to about 198,700 and one deposit-and-transfer at 266,923 leave room, and estimates made after activation include the new price.
- Ruled out: the run with code at the signer (eip8151_signer_code) reverts: that is the admin key's migration notice, the row rotate-signer-before-migrating|0xe3f5...9aa1 (filed format-1 card e3f5cf13-rotate-signer-before-migrating), not folded here.
- Ruled out: the filed format-1 card e3f5cf13-sender-gas-limits says the transaction passes with more gas and that no source is in the dossier; the source is verified, and no more-gas run exists, so this card stays a candidate.

### Questions

- Replay 0xe90c4c4389af46244cf67cbfc57019e8eaa191a57d6dd6706c19e0e44b3e20df with run eip8151_more_gas: the dossier has only today, eip8151, eip8151_signer_code and eip8151_signer_delegated, so the gas this transfer needs under EIP-8151 is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
