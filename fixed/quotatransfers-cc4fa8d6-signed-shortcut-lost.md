---
id: quotatransfers-cc4fa8d6-signed-shortcut-lost
format: 2
title: Loopring wallet owners with real code lose ECDSA relay signatures
status: confirmed
severity: INFORMATIONAL
justification: 'Migration notice: ECDSA signatures stop for accounts with real code; direct transfers, approvals
  and calls stay open.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc4fa8d650bb137515272f12276e259537e53242'
  name: QuotaTransfers
  project: loopring
  code: verified
  code_url: https://etherscan.io/address/0xcc4fa8d650bb137515272f12276e259537e53242#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell wallet owners who move to real code to call transfers, approvals and calls directly or sign with the
  WALLET (ERC-1271) type.
evidence_level: source
checks:
- id: meta
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  lines:
  - 3929
  - 3973
  has: require(metaTxHash.verifySignatures(signers, signatures), "INVALID_SIGNATURES");
  says: executeMetaTx is public and requires a valid signature for each declared signer
  for:
  - evidence-2
  - what
- id: types
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  lines:
  - 3400
  - 3411
  has: return recoverECDSASigner(signHash, stripped) == signer;
  says: EIP_712 and ETH_SIGN compare the ECDSA recovery with the signer; the WALLET type calls ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  line: 3464
  has: return ecrecover(signHash, v, r, s);
  says: the ECDSA recovery calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  lines:
  - 3414
  - 3434
  has: result.toBytes4(0) == ERC1271_MAGICVALUE
  says: the WALLET type staticcalls isValidSignature on the signer and accepts the legacy magic value
  for:
  - action
  - evidence-1
  - what
- id: signers
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  lines:
  - 4815
  - 4822
  has: return isOnlySigner(Wallet(wallet).owner(), signers);
  says: transfers, approvals, calls and the delayed quota change require the wallet's owner as sole signer
  for:
  - what
- id: majority
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  lines:
  - 4823
  - 4829
  has: GuardianUtils.SigRequirement.OwnerRequired
  says: an immediate quota change needs the owner plus a majority of the wallet's guardians
  for:
  - notes
- id: ownerreq
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  lines:
  - 4316
  - 4317
  has: require(walletOwnerSigned, "WALLET_OWNER_SIGNATURE_REQUIRED");
  says: the owner must be among the signers
  for:
  - notes
- id: direct
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  lines:
  - 4431
  - 4439
  has: msg.sender == Wallet(wallet).owner() ||
  says: the module's functions also accept a direct call from the wallet's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transferfn
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  lines:
  - 4690
  - 4708
  has: transferInternal(wallet, token, to, amount, logdata);
  says: transferToken moves the wallet's tokens and accepts a direct call from the wallet's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callfn
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  lines:
  - 4710
  - 4728
  has: return callContractInternal(wallet, to, value, data);
  says: callContract makes a call from the wallet and accepts a direct call from the wallet's owner
  for:
  - action
  - justification
  - what
- id: approvefn
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  lines:
  - 4730
  - 4747
  has: approveInternal(wallet, token, to, amount);
  says: approveToken approves a spender for the wallet and accepts a direct call from the wallet's owner
  for:
  - action
  - justification
  - what
- id: approvecallfn
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  lines:
  - 4749
  - 4772
  has: approveInternal(wallet, token, to, amount);
  says: approveThenCallContract approves and calls and accepts a direct call from the wallet's owner
  for:
  - action
  - justification
  - what
- id: quotafn
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  lines:
  - 4666
  - 4676
  has: controller.quotaStore().changeQuota(wallet, newQuota, now.add(delayPeriod));
  says: changeDailyQuota changes the wallet's quota after the delay and accepts a direct call from the wallet's
    owner
  for:
  - notes
- id: immediate
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  lines:
  - 4678
  - 4688
  has: onlyFromMetaTx
  says: changeDailyQuotaImmediately can only be called through a meta-transaction
  for:
  - notes
- id: delay
  call: '0xcc4fa8d650bb137515272f12276e259537e53242'
  fn: delayPeriod()(uint256)
  is: 86400
  says: the delayed quota change waits 86,400 seconds
  for:
  - notes
- id: controller
  call: '0xcc4fa8d650bb137515272f12276e259537e53242'
  fn: controller()(address)
  is: '0x728348A947B808483365Bf24F5f7886f0a9786Bf'
  says: the Loopring controller this module is wired to
  for:
  - evidence-3
- id: registryaddr
  call: '0x728348a947b808483365bf24f5f7886f0a9786bf'
  fn: moduleRegistry()(address)
  is: '0x6fe80ea9F97eE1BA340Ac43727F4d76E78493Cb0'
  says: the controller's module registry
  for:
  - evidence-3
- id: registry
  call: '0x6fe80ea9f97ee1ba340ac43727f4d76e78493cb0'
  fn: isModuleRegistered(address)(bool)
  args:
  - '0xcc4fa8d650bb137515272f12276e259537e53242'
  is: true
  says: the module is registered in Loopring's module registry
  for:
  - evidence-3
  - what
- id: team
  source: '0xcc4fa8d650bb137515272f12276e259537e53242'
  file: QuotaTransfers.sol
  line: 3
  has: Copyright 2017 Loopring Project Ltd (Loopring Foundation).
  says: the verified source names Loopring Project Ltd as its copyright holder
  for:
  - project
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cc4fa8d6, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19): Loopring''s QuotaTransfers wallet module recovers ECDSA meta-transaction
    signatures and compares them with the declared signer, but the wallet owner can call transfer, approve, call
    and delayed-quota functions directly beside the relayed path, and the WALLET type asks the signer''s code via
    ERC-1271, so the amended text covers it (no unfixed). Author and refuter agree on the move; no reader correction.
    Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the verified source recovers ECDSA meta-transaction signatures and compares them with the declared signer; the WALLET type asks the signer's ERC-1271, and the wallet owner can call transfer, approve, call and quota functions directly beside the relayed path, so the amended text covers it (no unfixed); the module is registered in the module registry; no other card covers this contract."
  claims: "250d3ec65ab26f2524c5e8340b9648d615e504081ac1f9c90676653c67f85f5a"
related: []
---

## What happens

Loopring's wallet module moves and approves a wallet's tokens and calls contracts on its owner's meta-transactions. A signer with real code loses ECDSA signatures; the owner can call them directly, and the WALLET type asks the signer's code via ERC-1271. EIP-7702 delegations keep working.

## Evidence

- The [verified source](https://etherscan.io/address/0xcc4fa8d650bb137515272f12276e259537e53242#code) recovers ECDSA signatures with ecrecover and compares them with the declared signer; the WALLET type asks the signer's ERC-1271.
- The [module](https://etherscan.io/address/0xcc4fa8d650bb137515272f12276e259537e53242#code) accepts a direct call from the wallet's owner beside the relayed meta-transaction.
- The [module registry](https://etherscan.io/address/0x6fe80ea9F97eE1BA340Ac43727F4d76E78493Cb0#code) lists this address as a registered module.

## Reviewer notes

### Mechanism

executeMetaTx (MetaTxModule 3929-3997) is public and extracts the wallet from data; checkSigners (4167-4182) calls QuotaTransfers.verifySigners (4804-4834): transfers, approvals, calls and the delayed quota change need the wallet's owner alone (4815-4822); changeDailyQuotaImmediately needs the owner plus a guardian majority (4823-4829; GuardianUtils.requireMajority 4277-4359, owner required 4316-4317). verifySignatures (3365-3384) calls verifySignature (3386-3412): the WALLET type staticcalls signer.isValidSignature(bytes,bytes) and accepts 0x20c13b0b (3414-3434); EIP_712 and ETH_SIGN compare recoverECDSASigner (3436-3468, ecrecover 3464) with the declared signer. Under EIP-8151 ecrecover returns nothing for an account with real code, so those types fail and executeMetaTx reverts INVALID_SIGNATURES (3973). The same functions carry onlyFromMetaTxOrWalletOwner (SecurityModule 4431-4439): msg.sender == Wallet(wallet).owner() or the module itself (call at 3987), so the owner can call transferToken (4690-4708), callContract (4710-4728), approveToken (4730-4747), approveThenCallContract (4749-4772) and changeDailyQuota (4666-4676) directly. changeDailyQuotaImmediately (4678-4688) is onlyFromMetaTx; delayPeriod is 86,400 seconds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the WALLET type asks the signer's code via isValidSignature(bytes,bytes) (3414-3434), so a code account with the legacy interface keeps a signed path; the ECDSA types still stop.
- Ruled out: signer-upgrade-only (PQ-17): the owner keeps the same acts by direct call (4431-4439, 4690-4772, 4666-4676), so only the signed shortcut is lost (PQ-19).
- Ruled out: changeDailyQuotaImmediately as a direct path: it is onlyFromMetaTx (4685); changeDailyQuota changes the quota after delayPeriod 86,400 seconds (4673-4675).
- Ruled out: guardians: they only sign changeDailyQuotaImmediately (4824-4829, 4316-4317); a guardian with real code can use the WALLET type if its code has the legacy interface.
- Ruled out: an empty recovery: recoverECDSASigner returns address(0), compared with the declared signer (3403, 3408), not a boolean; checkSigners requires the owner (4822) or a guardian (4310).
- Ruled out: a fixed gas amount: ecrecover gets all remaining gas (3464, no gas parameter); the dossier lists no replay.
- Ruled out: signature-rechecked (PQ-15): the signature is checked in the same call that uses it (3972-3987), not rechecked later.
- Ruled out: an unused implementation: not a proxy (tool facts: no DELEGATECALL or upgrade selector); registered in Loopring's ModuleRegistry, its functions are public or open to the owner.
- Ruled out: something failing with nobody migrating: no fixed gas and no replay in the dossier; only real-code accounts stop recovering.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
