---
id: multisigbridge-843ecfdb-rotate-signer-before-migrating
format: 2
title: Bridge payouts wait on three dormant managers' keys vouching or a quorum change
status: candidate
severity: INFORMATIONAL
justification: Users' bridged funds leave only on three manager signatures; users cannot make the managers'
  accounts vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  name: MultiSigBridge
  code: verified
  code_url: https://etherscan.io/address/0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81#code
  copies: 1
  upgradeable: 'no'
  admin: '0x60026525f06e886d30f18d5da25f3d1ef82993ef'
value:
  usd: 29
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have the managers vouch for their signatures or add managers with createOrSignManagerChange before either
  account takes code.
evidence_level: source
checks:
- id: recover
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1126
  has: address mAddress = ECDSA.recover(hash, sign);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 146
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile directly
  for:
  - what
- id: member
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1128
  has: if (managers[mAddress] == 1) {
  says: a recovered address counts only if it is a stored manager
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1115
  has: return sManagersCount >= current_min_signatures;
  says: the count of manager signatures must reach current_min_signatures
  for:
  - action
  - evidence-1
  - justification
  - what
- id: count
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1194
  has: uint numerator = rate * managerCounts + DENOMINATOR - 1;
  says: the quorum is 66% of the managers, rounded up
  for:
  - justification
  - what
- id: min
  call: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  fn: current_min_signatures()(uint8)
  is: '3'
  says: three manager signatures are needed at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: managers
  storage: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: the manager list holds four addresses
  for:
  - justification
  - what
- id: withdraw-sig
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1068
  has: require(validSignature(vHash, signatures), "Valid signatures fail");
  says: a withdrawal requires the managers' signatures
  for:
  - evidence-1
  - what
- id: withdraw-eth
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1073
  has: to.sendValue(amount);
  says: a withdrawal pays out ETH
  for:
  - what
- id: withdraw-token
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1070
  has: transferERC20(ERC20, to, amount);
  says: or tokens
  for:
  - what
- id: erc1271
  selector: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: erc1271-legacy
  bytecode: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: change
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1081
  has: function createOrSignManagerChange(
  says: a manager change function exists
  for:
  - action
  - evidence-2
- id: change-sig
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1088
  has: require(validSignature(vHash, signatures), "Valid signatures fail");
  says: a manager change needs the managers' quorum
  for:
  - action
  - evidence-2
- id: change-apply
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  lines:
  - 1089
  - 1090
  has: addManager(adds);
  says: it removes and adds managers
  for:
  - action
  - evidence-2
- id: seed-lock
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1186
  has: require(seedManagers[remove] == 0, "Can't exit seed manager");
  says: a seed manager can never be removed
  for:
  - action
  - evidence-2
  - what
- id: seed0
  storage: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  slot: '0x042a1fff57ec7744db222d29fb91980f3451ebf0dbcc8783717cc1b91b5d39e1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xa70b2095f49a54c4aed44bd19b27dd2d0d9a021e is a seed manager
  for:
  - evidence-2
  - what
- id: seed1
  storage: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  slot: '0xe69b61918e066825bf6fa5614424883d9729566a94719762ef7272de19e708b4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x92623bb11b2b994d84fdac1de1a24519a34c40b8 is a seed manager
  for:
  - evidence-2
  - what
- id: seed2
  storage: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  slot: '0x88ee28062c54919ba66362f443bb2c2e408cdc43ef9c6264aefbd136cec8190d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x32b8958dae964b0c9d534fa31d81fc0f6a40d8b3 is a seed manager
  for:
  - evidence-2
  - what
- id: seed3
  storage: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  slot: '0x8f8e9fd8cbd22ded947f6f5cdb2d86b7c5da5b9a6cf68c63f86579d1ae26f260'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 0xc6a37d3b72dddbfe6f4cfa83036515d41293ff0f is a manager but not a seed
  for:
  - evidence-2
  - what
- id: m0
  call: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  fn: ifManager(address)(bool)
  args:
  - '0xa70b2095f49a54c4aed44bd19b27dd2d0d9a021e'
  is: 'true'
  says: 0xa70b...021e is a manager
  for:
  - what
- id: m3
  call: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  fn: ifManager(address)(bool)
  args:
  - '0xc6a37d3b72dddbfe6f4cfa83036515d41293ff0f'
  is: 'true'
  says: 0xc6a3...ff0f is a manager
  for:
  - what
- id: n0
  nonce: '0xa70b2095f49a54c4aed44bd19b27dd2d0d9a021e'
  is: 14
  says: the submitting manager has sent 14 transactions
  for:
  - what
- id: n0-last
  nonce: '0xa70b2095f49a54c4aed44bd19b27dd2d0d9a021e'
  is: 14
  at: 17257923
  says: all 14 were sent by block 17,257,923 (2023-05-14)
  for:
  - what
- id: last-tx
  tx: '0xc47663a68530381f0c4a35da2728b68ed3dc6e586cb1dcc0d927c2912a3fef39'
  to: '0xec32910873dfbd0f679f7d3020ff2ad1337f810b'
  ok: true
  says: its last transaction was a transfer to another address, not a bridge call
  for:
  - what
- id: n1
  nonce: '0x92623bb11b2b994d84fdac1de1a24519a34c40b8'
  is: 0
  says: this manager has never sent a transaction
  for:
  - what
- id: n2
  nonce: '0x32b8958dae964b0c9d534fa31d81fc0f6a40d8b3'
  is: 0
  says: this manager has never sent a transaction
  for:
  - what
- id: n3
  nonce: '0xc6a37d3b72dddbfe6f4cfa83036515d41293ff0f'
  is: 0
  says: this manager has never sent a transaction
  for:
  - what
- id: c0
  code: '0xa70b2095f49a54c4aed44bd19b27dd2d0d9a021e'
  is: empty
  says: manager has no code
  for:
  - what
- id: c1
  code: '0x92623bb11b2b994d84fdac1de1a24519a34c40b8'
  is: empty
  says: manager has no code
  for:
  - what
- id: c2
  code: '0x32b8958dae964b0c9d534fa31d81fc0f6a40d8b3'
  is: empty
  says: manager has no code
  for:
  - what
- id: c3
  code: '0xc6a37d3b72dddbfe6f4cfa83036515d41293ff0f'
  is: empty
  says: manager has no code
  for:
  - what
- id: upgrade
  call: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  fn: upgrade()(bool)
  is: 'false'
  says: no successor has been approved, so the owner's sweep functions are shut
  for:
  - justification
- id: deposit-token
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1321
  has: token.safeTransferFrom(from, address(this), amount, bugERC20s);
  says: users deposit tokens to cross out
  for:
  - whose
- id: deposit-eth
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1327
  has: require(msg.value == amount, "Inconsistency Ethereum amount");
  says: or ETH
  for:
  - whose
- id: deposit-event
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1329
  has: emit CrossOutFunds(from, to, amount, ERC20);
  says: the deposit is logged for the other chain
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  is: '15893104726673092'
  says: the bridge holds about 0.016 ETH
  for:
  - whose
- id: manager-gate
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  lines: [1010, 1012]
  has: require(managers[msg.sender] == 1
  says: 'only a stored manager submits a payout or a manager change, so the sending manager''s transaction can
    carry the vouches'
  for:
  - what
- id: gate-withdraw
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1056
  has: isManager
  says: createOrSignWithdraw is gated by isManager, so only a manager sends it
  for:
  - notes
- id: gate-change
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1081
  has: isManager
  says: createOrSignManagerChange is gated by isManager, so only a manager sends it
  for:
  - notes
- id: gate-upgrade
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1097
  has: isManager
  says: createOrSignUpgrade is gated by isManager, so only a manager sends it
  for:
  - notes
sources:
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-843ecfdb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MultiSigBridge: payouts, manager changes and upgrades need 3 of 4 managers'' ECDSA signatures (plain
    OpenZeppelin ECDSA, no ERC-1271); a manager quorum can change the set with createOrSignManagerChange, but the
    three seed managers can never be removed (line 1186). Moved from signer-upgrade-only to rotate-signer-before-migrating,
    INFORMATIONAL (PQ-17), impact funds-locked: once two managers have real code no quorum remains and the owner''s
    sweep needs an approved upgrade. Idle: three managers never sent a transaction. The refuter agrees, including
    on funds-locked; no correction to the author''s draft.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the 3-of-4 ECDSA quorum, the four managers, the manager-change path and the seed managers' removal guard. PQ-17 INFORMATIONAL with funds-locked fits as the refuter argued."
  claims: "2f579d24c2eaaf115e2475d605dca4524931383fe3bb63506a01977e61a346e3"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checked every claim against the node re-runs in brief.md (all source, storage, call, nonce, tx and code checks ok) and against the verified source: getManagerFromSignatures recovers with plain ECDSA and counts only stored managers with no ERC-1271 selector in the code, the quorum call returns 3 of the 4 stored managers, and createOrSignManagerChange (the only setter) itself needs that quorum while preValidateAddsAndRemoves bars removing the three seed managers, so no user can rotate or make the managers' accounts vouch; the owner sweep functions upgradeContractS1/S2 require upgrade == true, which only the quorum-signed createOrSignUpgrade sets and which is false at the block. The unfixed: third-party reading holds: users lose the bridged payouts and the managers are the only actors; the filed PQ-5 card on this address is a different issue (key forgery, not the migration lock), so not a duplicate."
  claims: "4e0254fadee66bc91e98eecb9b4aa1fab1ea919ab299078019e1638eae97ae9e"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds on re-runs at block 26438999 and on the verified source: the 3-of-4 ECDSA quorum (current_min_signatures=3, slot 0x7=4, ECDSA.recover at line 1126, managers[mAddress]==1 at 1128) with no ERC-1271 selector, the only owner exits (upgradeContractS1/S2) gated behind upgrade==true, which the quorum-signed createOrSignUpgrade alone sets and which reads false at the block, so users' bridged funds leave only on manager signatures; my own reads at 0x1936d57 confirm slot 0x7=4 and the three seed slots (1,1,1,0), matching the brief's re-run. unfixed: third-party stands: users lose, and the ones who must act (vouch or rotate via createOrSignManagerChange, itself quorum-gated) are the managers, not the losers."
  claims: "b4874819ea3ac480af7fa98c8cdae1683bc571f3e6f17a4d9d46cedab6aa4689"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: payouts are manager-submitted (isManager, the manager-gate source check): the sending manager
    calls the other managers'' accounts first in its own transaction and their accounts vouch for the quorum
    signatures, and the same vouches keep the quorum-signed manager change working'
- who: "skylenet:T-01a29008-ad5c-743a-96d4-5ab48eff00af, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The manager-gate source check now matches the isManager modifier's require(managers[msg.sender] == 1); all checks re-ran."
  claims: "216119f8d6a9f34ef49f6a387f0a6b821e308a4cd32fe8fc991f36d71b6d6531"
related: []
---

## What happens

This bridge pays out ETH and tokens when three of its four managers sign with ECDSA. Only a manager submits a payout, so the sending manager calls the other managers' accounts first and their accounts vouch in that transaction.

## Evidence

- [getManagerFromSignatures](https://etherscan.io/address/0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81#code) counts only recovered addresses that are managers; a payout needs three, and no ERC-1271 path exists.
- [preValidateAddsAndRemoves](https://etherscan.io/address/0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81#code) refuses to remove the three seed managers; others can be added or removed when three managers sign.

## Reviewer notes

### Mechanism

createOrSignWithdraw, createOrSignManagerChange and createOrSignUpgrade can be called only by a manager (isManager, line 1011) and each requires validSignature (lines 1068, 1088, 1104). validSignature prefixes the hash and calls getManagerFromSignatures, which recovers each 65-byte signature with OpenZeppelin's ECDSA.recover (plain ecrecover, line 146; no SignatureChecker, no ERC-1271), counts it only if managers[recovered] == 1 (line 1128), rejects duplicates, and needs the count to reach current_min_signatures (line 1115). That is ceil(66% of managers) (line 1194): 3 of the 4 managers at the block. Withdrawals pay ETH (sendValue) or tokens (transfer or mint). createOrSignManagerChange adds and removes managers and recomputes the quorum, but preValidateAddsAndRemoves refuses to remove a seed manager (line 1186); the three constructor managers are seeds, the fourth is not. The contract is not upgradeable; its own 'upgrade' only names a successor after a quorum signs, then the owner (an EOA) sweeps funds there. With two managers at real code, the quorum cannot be met, so no payout, manager change or move to a successor can happen; the owner has no path that moves funds without it. Activity: only 0xa70b...021e among the managers has ever sent a transaction (the others have nonce 0); its last, at block 17,257,923 (2023-05-14), was a plain ETH transfer elsewhere, and its nonce is unchanged since. Any manager can restart the signed functions by calling them again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a manager with real code: both isValidSignature selectors are absent; recovery is OpenZeppelin ECDSA.recover.
- Ruled out: a fixed gas amount to the precompile: the source calls ecrecover with Solidity's built-in, which forwards all gas.
- Ruled out: a direct path without signatures: owner-only functions move funds only after a quorum-signed upgrade sets upgrade = true.
- Ruled out: an upgradeable signer set by code upgrade only: the managers change only by createOrSignManagerChange.
- Ruled out: a closed path: the managers have no code and three never sent a transaction (presumed live).
- Ruled out: a fix the users can run: payouts are manager-submitted (isManager at MultiSigBridge.sol 1010-1012, used by createOrSignWithdraw at 1056), so the submitting manager calls the other managers' accounts first and their accounts vouch: covered under the owner's ruling 3.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: reworked for the second reader's re-check (#3442): the manager-change citation corrected to lines 1081-1093, and moved under the lead's 08:56 ruling (payouts are manager-submitted, so the sending manager's transaction carries the vouches) with the isManager caller-gate source check added.
- 2026-12-28: #6053, #6162: isManager gates every payout; covered.
- 2026-12-29: census (owner merge of #6162): status back to candidate, as nobody has checked the card as it now stands.
