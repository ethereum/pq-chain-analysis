---
id: contract-f89bfff3-rotate-signer-before-migrating
format: 2
title: Signed payouts stop if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  code: bytecode
  code_url: https://etherscan.io/address/0xf89bfff3982a4afba26377411c30b8cad856dc63#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
value:
  usd: 180
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a signer key that stays a plain account with setSmartWalletOwner before the signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  has: '818060045416911614'
  says: the recovered address is compared with the signer stored in slot 4
  for:
  - evidence-1
  - justification
  - what
- id: wdsig
  call: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  data: '0x2389084b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041e5ddc160e4c8f92de507c7db9b982d4f9b7197bfa421864aeadc586bc96b09ae0ba0c5b131650ae4994cff1839341d00f3735ef5abc62ac8fe2cf50f65208e2a1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signature is invalid
  says: a payout of the contract's ETH signed by another key is refused
  for:
  - evidence-1
  - what
- id: paysig
  call: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  data: '0x1e2f6d3a000000000000000000000000d6741eeef268a1c609100e57c9b07ea97a80f1f4000000000000000000000000f3e18acc43ffbf453547e65ea7427f46651aa6e30000000000000000000000000000000000000000000000000000000000000005000000000000000000000000ae6bd34dfb68a836703f7cd95573fdf394446d5c000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000c800000000000000000000000000000000000000000000000000000000000382d50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041e5ddc160e4c8f92de507c7db9b982d4f9b7197bfa421864aeadc586bc96b09ae0ba0c5b131650ae4994cff1839341d00f3735ef5abc62ac8fe2cf50f65208e2a1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signature is invalid
  says: a split payment signed by another key is refused
  for:
  - evidence-1
  - what
- id: strings
  bytecode: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  has: 4572726f722073656e64696e6720657468657220746f2073706f6e736f72
  says: the code sends ether to a sponsor (revert text 'Error sending ether to sponsor')
  for:
  - what
- id: auditor
  bytecode: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  has: 4572726f722073656e64696e6720657468657220746f2061756469746f72
  says: the code sends ether to an auditor (revert text 'Error sending ether to auditor')
  for:
  - what
- id: signer
  storage: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  slot: 4
  is: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  says: the stored signer key
  for:
  - action
  - what
- id: owner
  call: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  fn: owner()(address)
  is: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eoa
  code: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - evidence-2
  - what
- id: live
  nonce: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  min: 3368
  says: the signer and owner account has sent transactions
  for:
  - evidence-2
- id: setowner
  call: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  data: '0xa9c09acc0000000000000000000000002222222222222222222222222222222222222222'
  from: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  is: 0x
  says: the owner can call setSmartWalletOwner to set a new signer
  for:
  - action
  - evidence-2
  - justification
- id: setother
  call: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  data: '0xa9c09acc0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another caller cannot set the signer
  for:
  - evidence-2
- id: setbytes
  bytecode: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  has: 600454161760045580f3
  says: setSmartWalletOwner writes the new signer into slot 4
  for:
  - action
  - evidence-2
  - justification
- id: wdowner
  call: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  data: '0xa38854130000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0xc1acf4a7e6198403e0f4f8ac86c145dc50b352e1'
  is: 0x
  says: the owner can withdraw the contract's 0.1 ETH with withdrawOwner, without a signature
  for:
  - what
- id: no1271
  selector: '0xf89bfff3982a4afba26377411c30b8cad856dc63'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 path for a signer with code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f89bfff3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified payout contract: ETH payouts and sponsor and auditor shares go through only on a signature
    from the key in slot 4, the owner 0xc1ac...52e1 (no code, 3,368 txs), who can swap it with setSmartWalletOwner
    and withdraw the 0.1 ETH directly. Open path. PQ-17, INFORMATIONAL. Refuter agreed (the signed paths also mint
    and burn TriAngels, not mentioned but not contradicted). Candidate (bytecode evidence).'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified payout contract: ETH payouts and sponsor and auditor shares go through only on a signature from the key in slot 4, the owner 0xc1ac...52e1 (no code, 3,368 txs), who can swap it with setS..."
  claims: "c4c620a53afb70ec2ebd3e48dceb38d8c44f531773dd2682e260ba17d4781527"
- who: "skylenet:T-01a260d3-9ae5-755b-8608-cd8613e294f0, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified payout contract: signed payouts recover to the slot-4 signer and the owner can setSmartWalletOwner or withdrawOwner; the 0.1 ETH is not locked while the owner can act."
  claims: "c4c620a53afb70ec2ebd3e48dceb38d8c44f531773dd2682e260ba17d4781527"
related: []
---

## What happens

This contract pays out its ETH, and sends payment shares to a sponsor and an auditor, when its stored signer key signs the request. The signer is also the owner. If that account takes real code, signed requests fail; the owner can still withdraw ETH directly.

## Evidence

- The [bytecode](https://etherscan.io/address/0xf89bfff3982a4afba26377411c30b8cad856dc63#code) recovers the signer with ecrecover and reverts with "Signature is invalid" unless it is the stored signer.
- Its [setSmartWalletOwner](https://etherscan.io/address/0xf89bfff3982a4afba26377411c30b8cad856dc63#code) lets the owner, an account without code, replace the signer key.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Several entry points (selectors 0x2389084b, 0x1e2f6d3a, 0x3568271e, 0xab8b6374 and others taking a bytes signature) hash their arguments with the Ethereum Signed Message prefix, recover with OpenZeppelin ECDSA (precompile 0x01 called with all gas at 0x1e0f) and compare the result with storage slot 4 (offsets 0x327, 0x8b1, 0xb39), reverting with "Signature is invalid" otherwise. Slot 4 is the signer (getter 0x4ed18b53) and holds 0xc1ac...52e1, which is also owner() in slot 0. setSmartWalletOwner (0xa9c09acc, offset 0x522) requires CALLER == slot 0 and writes slot 4. withdrawOwner (0xa3885413) lets the owner send the contract's ETH without any signature, so funds are not locked. The owner check uses CALLER, so the owner can still rotate the signer after its own account takes code; signed requests fail in between. No pause flag or window guards the signed path; it is open at the block. An EIP-7702 delegation keeps recovering.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code.
- Ruled out: A dead or unknown key holder: the signer and owner is the same account, with no code and nonce 3,368 at the block.
- Ruled out: A rated gas finding: the recovery forwards all gas (GAS before STATICCALL), no constant gas amount.
- Ruled out: Copies: the dossier lists none; this address runs its own code and holds 0.1 ETH.
- Ruled out: Use: the only recorded recovery (tx 0x518463cd...eed57, block 18,842,217) was sent by the owner and failed; the dossier records no calls in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
