---
id: contract-0be88224-rotate-signer-before-migrating
format: 2
title: Replace the reward claim signer before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: One stored EOA signs each new reward share; if its account has real code the claims revert until
  the owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  code: bytecode
  code_url: https://etherscan.io/address/0x0be882244aeb7d6df790e47a49fbb5e54254378f#code
  copies: 9
  family: c193ae4513ebf77a49a04ad56354d281
  upgradeable: 'no'
  admin: '0x7473b6bec778c57c80ee38755ae5797f8e096fa7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call updateVerifyAddress with a new signer key before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: signer-slot
  storage: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: '0x00000000000000000000000087b262a1f0d7bebabea91183f9901efde158bbd8'
  says: storage slot 5 holds the claim signer 0x87b2…bbd8
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-call
  call: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  fn: verifyAddress()(address)
  is: '0x87b262a1f0d7bebabea91183f9901efde158bbd8'
  says: the contract reports 0x87b2…bbd8 as the address claims are checked against
  for:
  - what
- id: signer-eoa
  code: '0x87b262a1f0d7bebabea91183f9901efde158bbd8'
  is: empty
  says: the signer is an account with no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-call
  call: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  fn: owner()(address)
  is: '0x7473b6bec778c57c80ee38755ae5797f8e096fa7'
  says: the owner is 0x7473…6fa7
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x7473b6bec778c57c80ee38755ae5797f8e096fa7'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - evidence-2
  - what
- id: setter
  selector: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  fn: updateVerifyAddress(address)
  says: updateVerifyAddress is in the runtime code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-owner
  call: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  data: '0x8db9773d00000000000000000000000000000000000000000000000000000000000000b1'
  from: '0x7473b6bec778c57c80ee38755ae5797f8e096fa7'
  is: ''
  says: a call to updateVerifyAddress from the owner succeeds (simulated call)
  for:
  - action
  - evidence-2
  - what
- id: setter-stranger
  call: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  data: '0x8db9773d00000000000000000000000000000000000000000000000000000000000000b1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else's call to updateVerifyAddress reverts
  for:
  - evidence-2
  - what
- id: sig-reject
  call: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  data: '0x2ada8a32000000000000000000000000c477d038d5420c6a9e0b031712f61c5120090de90000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000001bbac7211d3cecfab6879f0d6e97b38e97e0c26d57d8785e0f637f5f180f064493743208d781769cfff85cd70d8e8cbc0b4f0c50d98e2095711fda5f466bb7dab8'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: invalid signature
  says: a claim signed by another key is refused with invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: sig-accept
  call: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  data: '0x2ada8a32000000000000000000000000c477d038d5420c6a9e0b031712f61c5120090de90000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000001bbac7211d3cecfab6879f0d6e97b38e97e0c26d57d8785e0f637f5f180f064493743208d781769cfff85cd70d8e8cbc0b4f0c50d98e2095711fda5f466bb7dab8'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: ''
  override:
    '0x0be882244aeb7d6df790e47a49fbb5e54254378f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x00000000000000000000000000000000000000000000000000000000000000b0'
    '0x00000000000000000000000000000000000000b0':
      code: '0x600160005260206000f3'
  says: with the stored signer set to the key that signed it, the same claim is accepted (simulated call)
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 signature check in the code
  for:
  - what
- id: eth-prefix
  bytecode: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a3332'
  says: the signed hash is wrapped as an Ethereum signed message
  for:
  - what
- id: boson
  call: '0xc477d038d5420c6a9e0b031712f61c5120090de9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  is: 0
  says: the contract holds no BOSON at the block
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: pool
  call: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  fn: rewards()(uint256)
  is: 300000000000000000000000
  says: the pool counter records 300,000 BOSON
  for:
  - what
- id: share
  call: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  fn: userPercentage(address)(uint256)
  args:
  - '0x02ca1d8193c44c93b696dffa249a2843fbb87e7e'
  is: 56400000000000000
  says: one claimant's recorded share is 5.64% (5.64e16 of 1e18)
  for:
  - what
- id: no-sig-claim
  call: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  data: '0x50303144'
  from: '0x02ca1d8193c44c93b696dffa249a2843fbb87e7e'
  is: ''
  override:
    '0x0be882244aeb7d6df790e47a49fbb5e54254378f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000000000000000000000007f0e10af47c1c7000000'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x00000000000000000000000000000000000000000000000000000000000000b0'
    '0x00000000000000000000000000000000000000b0':
      code: '0x600160005260206000f3'
  says: a claimant whose share is set is paid with no signature at all (simulated call)
  for:
  - what
- id: add-reward
  call: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  data: '0x74de4ec40000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7473b6bec778c57c80ee38755ae5797f8e096fa7'
  is: ''
  says: the owner can add to the pool again with addReward (simulated call)
  for:
  - notes
- id: tx-2021
  tx: '0xe13f556ce7a7d2501467d20df0bd830883ca014deeeeb8166a04a6e08b0a6175'
  to: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  ok: true
  says: a 2021 claim on this contract succeeded
  for:
  - evidence-3
  - what
- id: paid-2021
  logs: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  topic: '0xe6d858f14d755446648a6e0c8ab8b5a0f58ccc7920d4c910b0454e4dcd869af0'
  from: 12343453
  to: 12343453
  count: 1
  has: '0x131beb925ffd3200000'
  says: that claim emitted one Transferred event carrying 5,640 BOSON
  for:
  - evidence-3
  - what
- id: signer-then
  storage: '0x0be882244aeb7d6df790e47a49fbb5e54254378f'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000005'
  at: 12343453
  is: '0x00000000000000000000000087b262a1f0d7bebabea91183f9901efde158bbd8'
  says: the stored signer was already 0x87b2…bbd8 when that claim was accepted
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0be88224, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The only function that sets a user''s reward share takes a 96-byte ECDSA signature over contract,
    token, caller, share and nonce, and requires it to recover the signer in storage slot 5; updateVerifyAddress,
    owner-only (owner is a live EOA), replaces it. INFORMATIONAL, PQ-17: nothing fails unless that signer''s account
    takes real code, and the owner can replace it first. Users whose share is already set keep claiming through
    claim() without a signature, so only share-setting claims stop. The contract holds no token and no ETH at the
    block, so the path is dormant rather than closed. Candidate: the code is unverified and the card rests on runtime
    code and calls. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A claim that sets a user's share is refused with invalid signature unless it recovers the signer in storage slot 5; updateVerifyAddress is owner-only and replaces it, and users whose share is set claim without a signature. The contract holds no BOSON and no ETH at the block. PQ-17 and INFORMATIONAL fit; the card is a candidate from unverified code."
  claims: "ce1d535db0f2314da89a3e779670c86c30721b43fb288112d66d8fd1185ec230"
related: []
---

## What happens

The contract pays BOSON reward shares and holds no BOSON; a share is set with a signature from one stored address. The owner can replace that signer; users with a share claim without a signature. If the signer's account takes real code, the claim that sets a share reverts until the key is replaced.

## Evidence

- A [claim](https://etherscan.io/address/0x0be882244aeb7d6df790e47a49fbb5e54254378f#code) that sets a share is refused with "invalid signature" unless the signature recovers to the stored signer.
- [updateVerifyAddress](https://etherscan.io/address/0x0be882244aeb7d6df790e47a49fbb5e54254378f#code) replaces the signer for the owner only; the signer and the owner are both accounts with no code.
- A [2021 claim](https://etherscan.io/tx/0xe13f556ce7a7d2501467d20df0bd830883ca014deeeeb8166a04a6e08b0a6175) paid 5,640 BOSON to its caller; the contract holds no BOSON and no ETH at the block.

## Reviewer notes

### Mechanism

claim(address,uint256,uint256,bytes) (0x2ada8a32) hashes address(this), the token, msg.sender, the share and a nonce with keccak256, wraps the hash as an Ethereum signed message and calls ecrecover with all the gas left; the answer must equal storage slot 5, else "invalid signature". The signature is 96 bytes: v, r, s. The share is written to mapping slot 2 only when the caller's share is still zero; when it is set, the check and the write are both skipped. updateVerifyAddress(address) (0x8db9773d) writes slot 5 and is onlyOwner; the owner is slot 0 (0x7473…6fa7, no code) and the signer 0x87b2…bbd8 has no code either. claimWithoutSig() (0x50303144) pays the caller's share with no signature. rewardToken is slot 4 (BOSON 0xc477…0de9), the pool counter slot 6, the claimed-amount mapping slot 3; the payout is share*(pool-claimed)/1e18 and is transferred at 0xc9c. No delegatecall; the only other external calls are that transfer and a balanceOf in withdrawLostTokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: no ERC-1271 path: the selectors 0x1626ba7e and 0x20c13b0b are absent from the runtime code, and the only ecrecover site compares its answer with slot 5.
- Ruled out: not a fixed-gas recovery: the precompile is called with GAS, so the extra 3,100 gas per recovery costs nothing here.
- Ruled out: no delegatecall in the code; the external calls are the token transfer, a balanceOf in withdrawLostTokens and the precompile.
- Ruled out: the contract holds no BOSON and no ETH at the block, so no claim can be paid today; the path is dormant, not closed: the owner can add to the pool with addReward and fund the contract.
- Ruled out: the dossier holds no replay of this code, so no fork run is cited.
- Ruled out: the dossier's note says nine addresses run this code; this card is this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
