---
id: swapboxmultisigdex-3784695e-rotate-signer-before-migrating
format: 2
title: SwapBox multisig managers must rotate keys before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Managers' signatures stop counting once their accounts take real code; the other managers can replace
  them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3784695e050eddb50c512edb7c87557cab876780'
  name: SwapBoxMultiSigDex
  code: verified
  code_url: https://etherscan.io/address/0x3784695e050eddb50c512edb7c87557cab876780#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd914b87995f279e5ac13417b939573ca268fc8b8'
value:
  usd: 1064
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any manager key through createOrSignManagerChange before that manager's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x3784695e050eddb50c512edb7c87557cab876780'
  file: contracts/SwapboxMultiSignWallet.sol
  line: 1033
  has: return ecrecover(hash, v, r, s);
  says: a signature is recovered with ecrecover and nothing asks the signer's own code
  for:
  - evidence-1
  - justification
  - what
- id: counted
  source: '0x3784695e050eddb50c512edb7c87557cab876780'
  file: contracts/SwapboxMultiSignWallet.sol
  line: 965
  has: if (managers[mAddress] == 1) {
  says: a recovered address counts only if it is a stored manager
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x3784695e050eddb50c512edb7c87557cab876780'
  file: contracts/SwapboxMultiSignWallet.sol
  line: 951
  has: return sManagersCount >= current_min_signatures;
  says: the count must reach current_min_signatures
  for:
  - action
  - what
- id: managers
  call: '0x3784695e050eddb50c512edb7c87557cab876780'
  fn: current_min_signatures()(uint8)
  is: 3
  says: three signatures are needed at the block
  for:
  - what
- id: rotate
  source: '0x3784695e050eddb50c512edb7c87557cab876780'
  file: contracts/SwapboxMultiSignWallet.sol
  lines:
  - 922
  - 936
  has: function createOrSignManagerChange(
  says: createOrSignManagerChange adds and removes managers once validSignature passes
  for:
  - action
  - evidence-2
  - justification
- id: usdt-now
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3784695e050eddb50c512edb7c87557cab876780'
  is: 1064901648
  says: the contract's USDT balance at the block (6 decimals)
  for:
  - what
- id: usdt-then
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3784695e050eddb50c512edb7c87557cab876780'
  at: 24365972
  is: 1064901648
  says: the same balance right after the last recoveries
  for:
  - what
- id: manager-sends
  source: '0x3784695e050eddb50c512edb7c87557cab876780'
  file: contracts/SwapboxMultiSignWallet.sol
  lines: [711, 713]
  has: "require(managers[msg.sender] == 1, \"Only manager can execute it\");"
  says: "only a manager may send transferTo (isManager, a plain caller check), so the managers who sign each payout also submit it"
  for:
  - notes
- id: gate-transfer
  source: '0x3784695e050eddb50c512edb7c87557cab876780'
  file: contracts/SwapboxMultiSignWallet.sol
  line: 813
  has: isManager
  says: transferTo is gated by isManager, so only a manager sends it
  for:
  - notes
- id: gate-okx
  source: '0x3784695e050eddb50c512edb7c87557cab876780'
  file: contracts/SwapboxMultiSignWallet.sol
  line: 870
  has: isManager
  says: callOKXSwapTo is gated by isManager, so only a manager sends it
  for:
  - notes
- id: gate-change
  source: '0x3784695e050eddb50c512edb7c87557cab876780'
  file: contracts/SwapboxMultiSignWallet.sol
  line: 922
  has: isManager
  says: createOrSignManagerChange is gated by isManager, so only a manager sends it
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3784695e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SwapBox multisig managers must rotate keys before their accounts take real code. Transfers and manager
    changes need three signatures from the stored managers, checked with ECDSA. A manager whose account takes real
    code stops counting; an EIP-7702 delegation keeps working. It holds about 1,065 USDT, unchanged since block
    24,365,972. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact funds-locked, whose None. Refuter:
    agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validSignature counts only ecrecover results matching stored managers (SwapboxMultiSignWallet.sol:965,1033), no ERC-1271; createOrSignManagerChange rotates managers; all checks ok."
  claims: "4f5a85d40f4313726dd233b9b58542333147a53874c2fb194fff2e99a18715e7"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: a manager submits every payout (transferTo is isManager, contracts/SwapboxMultiSignWallet.sol:711-713, 813), so the sending manager's own transaction calls the other managers' key accounts first and they vouch for the signatures validSignature checks (:827), as they sign today; ETH leaves by sendValue with all gas (:836)."
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validSignature counts only ecrecover results that are stored managers (SwapboxMultiSignWallet.sol:946-965,1033); createOrSignManagerChange rotates; isManager (711-713) makes signers the senders"
  claims: "c9b1068f4c71c04a46d396314862a11ce041c902696718b06f809f06d6860013"
related: []
---

## What happens

Transfers and manager changes need three signatures from the stored managers, checked with ECDSA. A manager whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds about 1,065 USDT, unchanged since block 24,365,972.

## Evidence

- [getManagerFromSignatures](https://etherscan.io/address/0x3784695e050eddb50c512edb7c87557cab876780#code) recovers each signature with ecrecover and counts it only for a stored manager.
- [createOrSignManagerChange](https://etherscan.io/address/0x3784695e050eddb50c512edb7c87557cab876780#code) replaces managers when the current managers' signatures pass the same check.

## Reviewer notes

### Mechanism

transferTo, callOKXSwapTo and createOrSignManagerChange hash their arguments and call validSignature (line 946), which counts the signatures whose ecrecover result (line 1033) is a stored manager (line 965) and requires at least current_min_signatures (line 951; 3 at the block). createOrSignManagerChange (lines 922-943) adds and removes managers under the same check. No ERC-1271 path exists, so a manager whose account takes real code is never counted. The caller must also be a manager, but its own call adds only one signature to the count. If enough managers move unprepared to drop the count below the threshold, the quorum is lost for transfers and for rotation alike.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call by a manager that skips the signatures: transferTo (line 813) and callOKXSwapTo (line 870) call validSignature, so a direct call still needs three signatures.
- Ruled out: an owner exit: the owner (not a manager at the block) can only register or unregister tokens with transfer quirks (lines 1112-1120).
- Ruled out: an ERC-1271 path for managers with real code: validSignature and getManagerFromSignatures have none (lines 946-976).
- Ruled out: dormancy: the contract's last recoveries are at block 24,365,971 and the dossier lists no call in the 90 days to the block; no check reads calls, so the card does not claim it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6053 re-read and the census's ruling on #6162: transferTo, callOKXSwapTo and the manager change are isManager-gated, so only the managers send the paying call: covered. Impact set to liveness.
- 2026-12-29: census (owner merge of #6162): status back to candidate, as nobody has checked the card as it now stands.
