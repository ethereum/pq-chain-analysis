---
id: contract-a2275616-snark-verifier
format: 2
title: Escrow pays its last instalment against a proof a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: 'If it is funded again, a false proof releases the rest of the payment: the deployer''s own money. Spent today.'
category: classical-exposure
pattern: PQ-7
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: '0xa227561638a2d61c2dffe99d5de0b4a00331c6b3'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/a9908de996b44a012c070376f71b5ff48cd7797bc919687f6868fffe5ecf7caf.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Do not fund this escrow again; deploy one whose proof check uses a hash-based verifier.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a193-7f9f-7654-bc90-2a628ccb135a, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The escrow pays only the stored payee against a Groth16 proof checked with the BN254 pairing precompile; the deployer alone can fund it again, reopening the proof payout; a new deployment fixes it."
  claims: "1feeec680c12ab57535af7dcaf5a9a87909c2b2b440eff37884875eb0cca6194"
related: []
checks:
- id: pairing
  bytecode: '0xa227561638a2d61c2dffe99d5de0b4a00331c6b3'
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: collected
  tx: '0x20c220c25cf8511d3ba3cc8e545c4bb8d4b2a40241e1682a1bd61463fa724cbc'
  to: '0xa227561638a2d61c2dffe99d5de0b4a00331c6b3'
  ok: true
  says: a payee collected the rest with a proof
  for:
  - what
  - evidence-2
  - notes
- id: real
  call: '0xa227561638a2d61c2dffe99d5de0b4a00331c6b3'
  data: '0x0371001a25266058be4351de20071562ee0b65c639daff396ad785839b3e64609321eb872ed955f014e447476e318b0d9ef6473e79083d29dbc1d5fbd7ffa4d611ecc2001f7c323ca8eb39144578e48991dc3c61d333450a2dbc51bb5eef11dc47969d460262f759e8ec967963135bc36c0fc3d65dbc1d0212e53c3e77f6d8d03dc5d2470f1ffc2181f6b489561f885b866cd55387677e7d02e05c2a52c592a3ee14fa91217456f3dac447eb878e71ce67091d3e4cc408a119f5396cc0d67502915f1e531076c7abef2d64aaf7682579fa7f3260b91e2a6b6ffa811ee52189d0a90ba6d805d69914234e85b2e587ad3bcf5d402c280d0ec4442ec39bbf5ef35db15edc71000000000000000000000000000000005c629aa3b2edd8ee5dc25c2e952c2cc70000000000000000000000000000000029b01e85be9d8bf8c43aaacc9ea4af2d0000000000000000000000000000000000000000000000000000000001969639'
  at: 26646115
  is: 0x
  from: '0x0b1970a8b5182774bb245aaede4606a3a95fb368'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-2
  - notes
- id: changed
  call: '0xa227561638a2d61c2dffe99d5de0b4a00331c6b3'
  data: '0x0371001a25266058be4351de20071562ee0b65c639daff396ad785839b3e64609321eb872ed955f014e447476e318b0d9ef6473e79083d29dbc1d5fbd7ffa4d611ecc2001f7c323ca8eb39144578e48991dc3c61d333450a2dbc51bb5eef11dc47969d460262f759e8ec967963135bc36c0fc3d65dbc1d0212e53c3e77f6d8d03dc5d2470f1ffc2181f6b489561f085b866cd55387677e7d02e05c2a52c592a3ee14fa91217456f3dac447eb878e71ce67091d3e4cc408a119f5396cc0d67502915f1e531076c7abef2d64aaf7682579fa7f3260b91e2a6b6ffa811ee52189d0a90ba6d805d69914234e85b2e587ad3bcf5d402c280d0ec4442ec39bbf5ef35db15edc71000000000000000000000000000000005c629aa3b2edd8ee5dc25c2e952c2cc70000000000000000000000000000000029b01e85be9d8bf8c43aaacc9ea4af2d0000000000000000000000000000000000000000000000000000000001969639'
  at: 26646115
  reverts_with: '0x7fcdd1f4'
  from: '0x0b1970a8b5182774bb245aaede4606a3a95fb368'
  says: with one digit of the proof changed it is refused
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - notes
- id: collect-other
  call: '0xa227561638a2d61c2dffe99d5de0b4a00331c6b3'
  data: '0x0371001a25266058be4351de20071562ee0b65c639daff396ad785839b3e64609321eb872ed955f014e447476e318b0d9ef6473e79083d29dbc1d5fbd7ffa4d611ecc2001f7c323ca8eb39144578e48991dc3c61d333450a2dbc51bb5eef11dc47969d460262f759e8ec967963135bc36c0fc3d65dbc1d0212e53c3e77f6d8d03dc5d2470f1ffc2181f6b489561f885b866cd55387677e7d02e05c2a52c592a3ee14fa91217456f3dac447eb878e71ce67091d3e4cc408a119f5396cc0d67502915f1e531076c7abef2d64aaf7682579fa7f3260b91e2a6b6ffa811ee52189d0a90ba6d805d69914234e85b2e587ad3bcf5d402c280d0ec4442ec39bbf5ef35db15edc71000000000000000000000000000000005c629aa3b2edd8ee5dc25c2e952c2cc70000000000000000000000000000000029b01e85be9d8bf8c43aaacc9ea4af2d0000000000000000000000000000000000000000000000000000000001969639'
  at: 26646115
  reverts_with: '0xded7c80c'
  from: '0x1111111111111111111111111111111111111111'
  says: a caller that is not the stored payee is refused
  for:
  - what
  - notes
- id: owner
  call: '0xa227561638a2d61c2dffe99d5de0b4a00331c6b3'
  data: '0x3181aba5'
  is: '0x000000000000000000000000c0b75cb775e4dbe2c85aa2dc4209dae17c8522bc'
  says: the contract names the deployer 0xc0b75cb775e4dbe2c85aa2dc4209dae17c8522bc as its owner
  for:
  - what
  - whose
  - justification
  - action
  - notes
- id: empty
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa227561638a2d61c2dffe99d5de0b4a00331c6b3'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund
  call: '0xa227561638a2d61c2dffe99d5de0b4a00331c6b3'
  data: '0xc389424e000000000000000000000000000000000000000000000000000127570e429cb6'
  reverts_with: '0x201c04ab'
  from: '0xc0b75cb775e4dbe2c85aa2dc4209dae17c8522bc'
  says: funding it again as the deployer passes the caller, state and minimum checks and stops only at the ETH that must come with the
    call
  for:
  - what
  - evidence-3
  - justification
  - whose
  - action
  - notes
- id: refund-other
  call: '0xa227561638a2d61c2dffe99d5de0b4a00331c6b3'
  data: '0xc389424e000000000000000000000000000000000000000000000000000127570e429cb6'
  reverts_with: '0x618bbdd5'
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: reopen
  call: '0xa227561638a2d61c2dffe99d5de0b4a00331c6b3'
  data: '0x6d70ecfe00000000000000000000000000000000000000000000000000003c30b592ce4600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c11edf37a3a60fa3477c3c9851dd6e185c721861c70a829c08fc7ccad60bb622540ab3f27414d84c9bcd2df6758ec30fcafe3e97f9b4d9bd17773a7631c03d281c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xa227561638a2d61c2dffe99d5de0b4a00331c6b3':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000004723ccf98330e'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000002386f26fc10000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000004723ccf98330e'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000001000000000001'
  says: with the deployer's funding in place, the payee's call reaches the signature check
  for:
  - what
  - justification
  - notes
---

## What happens

This unverified escrow pays ETH to one approved payee, the last part against a zero-knowledge proof about a recent block. The proof system rests on the BN254 curve; whoever breaks its setup can make a false proof. The escrow is spent, but its deployer can fund it again.

## Evidence

- The [decompiled escrow](code/a9908de996b44a012c070376f71b5ff48cd7797bc919687f6868fffe5ecf7caf.sol) checks a Groth16 proof with the BN254 pairing precompile before it pays.
- [A payee](https://etherscan.io/tx/0x20c220c25cf8511d3ba3cc8e545c4bb8d4b2a40241e1682a1bd61463fa724cbc) collected the rest of the payment here with such a proof. With one digit of the proof changed, the same call is refused.
- The [contract](https://etherscan.io/address/0xa227561638a2d61c2dffe99d5de0b4a00331c6b3) holds no ETH. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The ETH form of 0x0c79f913e05fa33bd090e342fac8032ef90722fc's design, with its own signer, constants and shuffled selectors. The deployer 0xc0b75cb775e4dbe2c85aa2dc4209dae17c8522bc funds it with 0xc389424e: an amount of at least 324,729,831,595,190 wei plus a fixed 0.01 ETH, sent with the call. The function wants only that the escrow is not funded now, sets the funded byte of slot 6 and clears the byte that marks it as settled. 0x0371001a (11 words) answers only the stored payee and verifies a compressed Groth16 proof over BN254 before it pays the rest. The verification key is fixed in the code. To be stored, the caller also needs the approval of the fixed key 0x4a3247ddf06bc2dc81ff789f7e983b1b01118c37, which is another card. A new deployment fixes it: MEDIUM, as for the parent.

### Checks

- eth_getCode at block 26,680,000: 13,821 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0xa227561638a2d61c2dffe99d5de0b4a00331c6b3: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Funding was run as a call from the deployer with the amount and the fixed 0.01 ETH, its balance raised: it passes. One wei below the minimum is refused.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: the lead on #4657: a spent escrow that can be funded again mirrors both cards of 0x0c79f913. First read as closed, because only token funding had been tried.
