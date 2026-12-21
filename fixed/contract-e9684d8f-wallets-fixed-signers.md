---
id: contract-e9684d8f-wallets-fixed-signers
format: 2
title: BitGo WalletSimple locks its ETH once both fixed signers get real code
status: candidate
severity: INFORMATIONAL
justification: A real-code signer still approves by calling the wallet; funds lock only once both signers have real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9684d8f18f87371fff41782cd764f4d62b70ddb'
  code: decompiled
  code_url: code/0xa2bc6ede37dbeeb44a1cf3ae45d5e7722531fc7b459aa28785fd4cb815e5af7f.sol
  copies: 13
  family: afba64ae92917b3c4b74151d74c8a41c
  upgradeable: 'no'
value:
  usd: 465
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: A signer should move the wallet's ETH to a new wallet with replaceable signers before the other signer's
  account takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xe9684d8f18f87371fff41782cd764f4d62b70ddb'
  has: 60606040523615610095576000357c0100000000000000000000000000000000000000000000000000000000900480632079fb9a14610120578063391252151461016257806345550a51146102235780637df73e27146102ac578063979f1976146102da578063a0b7967b14610306578063a68a76cc14610329578063abe3219c14610362578063fc0f392d1461038757610095565b
  says: the dispatcher lists the same nine WalletSimple selectors; no setter among them
  for:
  - action
- id: twosigners
  storage: '0xe9684d8f18f87371fff41782cd764f4d62b70ddb'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the signer array holds exactly two entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0xe9684d8f18f87371fff41782cd764f4d62b70ddb'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xaa34c9150cc79f4a56478d7587b06b559fa275d8'
  says: signer 0 at the block
  for:
  - action
  - evidence-2
- id: s1
  call: '0xe9684d8f18f87371fff41782cd764f4d62b70ddb'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x7f892d59577a211c753273a3bec321b62bc3babd'
  says: signer 1 at the block
  for:
  - action
  - evidence-2
- id: n0
  nonce: '0xaa34c9150cc79f4a56478d7587b06b559fa275d8'
  is: 114
  says: signer 0 has sent 114 transactions
  for:
  - evidence-2
- id: n1
  nonce: '0x7f892d59577a211c753273a3bec321b62bc3babd'
  is: 13
  says: signer 1 has sent 13 transactions
  for:
  - evidence-2
- id: c0
  code: '0xaa34c9150cc79f4a56478d7587b06b559fa275d8'
  is: empty
  says: signer 0 has no code
  for:
  - evidence-2
- id: c1
  code: '0x7f892d59577a211c753273a3bec321b62bc3babd'
  is: empty
  says: signer 1 has no code
  for:
  - evidence-2
- id: callergate
  bytecode: '0xe9684d8f18f87371fff41782cd764f4d62b70ddb'
  has: 0060006103e53361075b565b15156103f057610002565b
  says: sendMultiSig passes CALLER to the isSigner routine at 0x75b and reverts unless it returns true
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xe9684d8f18f87371fff41782cd764f4d62b70ddb'
  has: 03816000866161da5a03f115
  says: the second signature is recovered by a CALL to the precompile with gas reduced by a constant 0x61da, not
    a fixed amount
  for:
  - what
- id: issigner2
  bytecode: '0xe9684d8f18f87371fff41782cd764f4d62b70ddb'
  has: 15156104cd57610002565b
  says: the recovered address must also pass the isSigner routine
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0xe9684d8f18f87371fff41782cd764f4d62b70ddb'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561050657610002565b
  says: the recovered address is compared with CALLER and must differ
  for:
  - evidence-1
  - justification
  - what
- id: nosetter
  selector: '0xe9684d8f18f87371fff41782cd764f4d62b70ddb'
  fn: setSigners(address[])
  absent: true
  says: no setter touches the signer array
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe9684d8f18f87371fff41782cd764f4d62b70ddb'
  is: '257435763168950200'
  says: the wallet holds 0.257 ETH
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-e9684d8f, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo-style wallet with exactly two stored signers: the caller must be a signer, and
    the other signer''s ECDSA signature is recovered. Re-rated HIGH to INFORMATIONAL, PQ-17 (the author filed PQ-19;
    the reader applied the family''s PQ-17 ruling): locks only once both signers have real code. Refuter agreed
    with the mechanism (read the signer storage).'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the two fixed signers lose; one signer sends sendMultiSig (code/0xa2bc6ede37dbeeb44a1cf3ae45d5e7722531fc7b459aa28785fd4cb815e5af7f.sol:40; CALLER to isSigner, card check callergate) and the other signer's wallet vouches for its signature (card checks ecrec, issigner2, notself); the payout is CALL 0x535 with gas GAS-0x8502 to the signed toAddress, not a 2,300-gas stipend."
related: []
---

## What happens

This old BitGo wallet holds its own sendMultiSig for two fixed signers: one calls, the other's ECDSA signature is recovered and must differ. A real-code signer can still call but no longer co-signs; a delegation still works. Funds lock once both signers have real code.

## Evidence

- [The wallet](https://etherscan.io/address/0xe9684d8f18f87371fff41782cd764f4d62b70ddb#code) runs its own sendMultiSig: CALLER must be a signer, the recovered co-signer must be a signer too and differ from the caller.
- [Signer 0](https://etherscan.io/address/0xaa34c9150cc79f4a56478d7587b06b559fa275d8) has sent 114 transactions, signer 1 has sent 13; the wallet holds 0.257 ETH.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly with the decompiler as a lead; the dossier's prior read found the same nine-selector dispatcher as the shared WalletSimple implementation 0x3fcc636d (behind other BitGo clones in this study), compiled here standalone rather than delegatecalled. sendMultiSig (selector 0x39125215) requires isSigner(CALLER) (jump to the signer-loop at 0x75b over the array at slot 0, length 2), then recovers a signature with a low-level CALL to the precompile at (remaining gas - 0x61da) -- gas-based, not a fixed amount -- requires the recovered address to also be a signer, and requires it to differ from CALLER (a plain EQ-ISZERO-JUMPI gate). With only two signers in the array, this means one signer must call and the other must sign; neither signer's own address can satisfy both roles. The only runtime SSTOREs set safeMode, the sequence id and the forwarder's init code; no function writes slot 0, so the signer pair cannot be replaced. Once one signer's account has real code it can still call (CALLER is only compared with the array and with the recovered signer, not checked for code size), but its ECDSA signature no longer recovers; once the second signer also has real code neither role can be filled by a valid signature and the wallet cannot pay out.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: fixed gas to the precompile: the CALL forwards (GAS - 0x61da), a reduction, not a fixed amount.
- Ruled out: an ERC-1271 path for a signer with code: the dispatcher's nine selectors match only the known WalletSimple set (view/sendMultiSig/forwarder functions); neither ERC-1271 selector appears.
- Ruled out: a signer setter or upgrade: the only SSTOREs touch safeMode, the sequence id and the forwarder init code; slot 0 (the signer array) is never written after the constructor, and there is no proxy slot.
- Ruled out: signers already with code: both signer accounts are empty at the block.
- Ruled out: a fault that someone can use today: not examined here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
