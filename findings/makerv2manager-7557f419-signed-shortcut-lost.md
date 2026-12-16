---
id: makerv2manager-7557f419-signed-shortcut-lost
format: 2
title: Argent wallet owners with real code lose relayed Maker DAI savings calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a wallet's owner moves to real code, and that owner can still call the module directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  name: MakerV2Manager
  project: argent
  code: verified
  code_url: https://etherscan.io/address/0x7557f4199aa99e5396330bac3b7bdaa262cb1913#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell wallet owners whose accounts take real code to call this module directly instead of signing a relayed
  call.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  file: MakerV2Manager.sol
  line: 546
  has: return ecrecover(_signedHash, v, r, s);
  says: the relayed call's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  file: MakerV2Manager.sol
  lines:
  - 663
  - 664
  has: return isOwner(_wallet, signer);
  says: the recovered address must be the wallet's owner
  for:
  - evidence-1
  - justification
  - what
- id: is-owner
  source: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  file: MakerV2Manager.sol
  line: 342
  has: return _wallet.owner() == _addr;
  says: the owner is the address the wallet stores
  for:
  - evidence-1
  - what
- id: one-sig
  source: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  file: MakerV2Manager.sol
  lines:
  - 667
  - 669
  has: return 1;
  says: a relayed call needs exactly one signature
  for:
  - evidence-1
- id: execute-sig
  source: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  file: MakerV2Manager.sol
  lines:
  - 446
  - 448
  has: if(requiredSignatures == 0 || validateSignatures(_wallet, _data, signHash, _signatures)) {
  says: execute runs the relayed data only after the signature validates
  for:
  - evidence-1
  - what
- id: direct-owner
  source: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  file: MakerV2Manager.sol
  line: 295
  has: 'require(msg.sender == address(this) || isOwner(_wallet, msg.sender), "BM: must be an owner for the wallet");'
  says: onlyWalletOwner accepts the module itself (a relayed call) or the wallet's owner as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: join
  source: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  file: MakerV2Manager.sol
  lines:
  - 1090
  - 1096
  has: onlyWalletOwner(_wallet)
  says: joinDsr is guarded by onlyWalletOwner
  for:
  - action
  - evidence-2
- id: exit
  source: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  file: MakerV2Manager.sol
  lines:
  - 1123
  - 1129
  has: onlyWalletOwner(_wallet)
  says: exitDsr is guarded by onlyWalletOwner
  for:
  - evidence-2
- id: exit-all
  source: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  file: MakerV2Manager.sol
  lines:
  - 1149
  - 1154
  has: onlyWalletOwner(_wallet)
  says: exitAllDsr is guarded by onlyWalletOwner
  for:
  - action
  - evidence-2
- id: swap
  source: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  file: MakerV2Manager.sol
  lines:
  - 1176
  - 1182
  has: onlyWalletOwner(_wallet)
  says: swapSaiToDai is guarded by onlyWalletOwner
  for:
  - evidence-2
- id: purpose
  source: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  file: MakerV2Manager.sol
  line: 958
  has: Module to convert SAI <-> DAI and lock/unlock MCD DAI into/from Maker's Pot
  says: the source describes the module's purpose
  for:
  - what
- id: team
  source: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  file: MakerV2Manager.sol
  line: 959
  has: '@author Olivier VDB - <olivier@argent.xyz>'
  says: the verified source names Argent
  for:
  - project
  - what
- id: registry-slot
  storage: '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  slot: '0x0'
  is: '0x000000000000000000000000c17d432bd8e8850fd7b32b0270f5afac65db0105'
  says: the module reads registry 0xc17d...0105
  for:
  - evidence-3
- id: registered
  call: '0xc17d432bd8e8850fd7b32b0270f5afac65db0105'
  fn: isRegisteredModule(address)(bool)
  args:
  - '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  is: true
  says: the registry lists this module as registered
  for:
  - evidence-3
- id: module-name
  call: '0xc17d432bd8e8850fd7b32b0270f5afac65db0105'
  fn: moduleInfo(address)(bytes32)
  args:
  - '0x7557f4199aa99e5396330bac3b7bdaa262cb1913'
  is: '0x4d616b657256324d616e61676572000000000000000000000000000000000000'
  says: the registry names it MakerV2Manager
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7557f419, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Argent MakerV2Manager relayed execute needs one ECDSA signature from wallet.owner(),
    no ERC-1271; owner calls the same functions directly; still registered. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: makerv2manager-7557f419-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "0e1bbfa8a0a9d1b8682428572b1bccb2b75496e8db24c1416ff7bcd75cb35173"
related: []
---

## What happens

This Argent module moves a wallet's DAI into and out of Maker's savings pot and swaps SAI and DAI. Its owner calls it directly, or signs with ECDSA for a relayer. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works, as does a direct call.

## Evidence

- [execute](https://etherscan.io/address/0x7557f4199aa99e5396330bac3b7bdaa262cb1913#code) recovers the relayed call's one signature with ECDSA and runs it only if it is the wallet's owner.
- [joinDsr, exitDsr and the swaps](https://etherscan.io/address/0x7557f4199aa99e5396330bac3b7bdaa262cb1913#code) also accept a direct call from the wallet's owner, with no signature.
- The [module registry](https://etherscan.io/address/0xc17d432bd8e8850fd7b32b0270f5afac65db0105) this module reads lists it as a registered module named MakerV2Manager.

## Reviewer notes

### Mechanism

execute (RelayerModule, lines 428-452) builds the signed hash, checks the incremental nonce and asks getRequiredSignatures, which OnlyOwnerModule fixes at 1 (lines 667-669). validateSignatures (lines 653-665) recovers that signature with ecrecover (recoverSigner, line 546) and compares it with the wallet's stored owner (isOwner, line 342). On a match the module calls itself with the relayed data. The functions it reaches (joinDsr, exitDsr, exitAllDsr, swapSaiToDai, swapDaiToSai, addModule; addInvestment and removeInvestment through joinDsr and exitDsr) are guarded by onlyWalletOwner (line 295), which accepts the module itself or the owner as caller, and by onlyWhenUnlocked, the guardian lock, which applies the same to both paths. Under EIP-8151 an owner whose account has real code recovers to nothing and the relayed call is refused, but the owner can call the same functions directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: validateSignatures (lines 653-665) compares the recovered address only.
- Ruled out: a gas amount fixed in the code: the recovery is Solidity's ecrecover, and invokeWallet forwards all gas (line 355).
- Ruled out: a relayer refund that the change would void: refund pays only for more than one signature (line 562), and this module requires exactly one.
- Ruled out: closed for good: the registry it reads lists it as registered at the block, so an owner can still add it to a wallet with addModule.
- Ruled out: which wallets have enabled this module and what DSR balances they hold were not read (that needs event logs); the card makes no claim about its use. The address itself holds no ETH, DAI or SAI and no pot balance at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
