---
id: contract-0b7187ea-wallets-fixed-signers
format: 2
title: Fixed-signer wallet locks 0.42 ETH once all but one signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if signers move to real code; two signers can first move the funds to another wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  code: decompiled
  code_url: code/0xe02d5f04eeb89424076303790a5f14ee1381c62a3e78125466004cf7d09ca9f0.sol
  copies: 28
  family: 1247b4675a669dd08ef87f518acfc150
  upgradeable: 'no'
value:
  usd: 764
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second signer moves to real code, send the funds, with two signer signatures, to a wallet whose
  signers can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  has: 6080604052600436106100555760003560e01c80630e537b8a146100cc5780633411c81c146102ed57806354fd4d5014610360578063736c0d5b1461038b578063dc8452cd146103f4578063ed2664901461041f575b
  says: 'the dispatcher lists six functions: two transfers (ETH 0x0e537b8a, ERC-20 0xed266490) and four views; none
    sets signers'
  for:
  - justification
  - what
- id: caller-eth
  bytecode: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  has: 336000808273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff166106b657600080fd5b
  says: the ETH transfer requires msg.sender to be flagged in the signer mapping (slot 0)
  for:
  - action
  - evidence-1
  - what
- id: caller-erc
  bytecode: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  has: 336000808273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff1661085a57600080fd5b
  says: the ERC-20 transfer requires msg.sender to be flagged in the signer mapping (slot 0)
  for:
  - action
  - what
- id: loop
  bytecode: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  has: 600080905060008090505b84518160ff161015610d3357
  says: the signature loop starts its count of valid signatures at zero, so the caller is not counted
  for:
  - justification
  - what
- id: ecrec
  bytecode: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  has: 6020604051602081039080840390855afa15801561
  says: each signature is recovered by a STATICCALL to the precompile forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: recsigner
  bytecode: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  has: 6000808273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff16610c4c57600080fd5b
  says: each recovered address must be flagged in the signer mapping (slot 0)
  for:
  - evidence-1
  - what
- id: confirm
  bytecode: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  has: 6002600089815260200190815260200160002060008273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff1615610cb457600080fd
  says: a signer may confirm a given transfer only once
  for:
  - what
- id: count
  bytecode: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  has: 6003548160ff161015610d4657600080fd
  says: the count of valid signatures must reach required (slot 3)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: req
  call: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  fn: required()(uint256)
  is: 2
  says: two signer signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  is: '423301006989983000'
  says: the wallet holds 0.42 ETH
  for:
  - what
  - whose
- id: payout
  tx: '0x3b2f236f2c164119416e403a8f3c86bd64f67b5835709c6287cacb1a188ae5f2'
  to: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  ok: true
  says: a signer-sent ETH transfer with signatures on this wallet succeeded (block 8,872,481)
  for:
  - evidence-2
  - justification
- id: s0
  call: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  data: '0x736c0d5b000000000000000000000000079fd0af7eca5b1f92b1e1c061ee10b025025f96'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x079fd0af7eca5b1f92b1e1c061ee10b025025f96 is a signer
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: c0
  code: '0x079fd0af7eca5b1f92b1e1c061ee10b025025f96'
  is: empty
  says: signer 0 has no code
  for:
  - action
  - evidence-2
  - justification
- id: n0
  nonce: '0x079fd0af7eca5b1f92b1e1c061ee10b025025f96'
  is: 4
  says: signer 0 has sent 4 transactions
  for:
  - notes
- id: s1
  call: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  data: '0x736c0d5b000000000000000000000000d83203d5c62801f2c277324db7ae32a061c405d3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xd83203d5c62801f2c277324db7ae32a061c405d3 is a signer
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: c1
  code: '0xd83203d5c62801f2c277324db7ae32a061c405d3'
  is: empty
  says: signer 1 has no code
  for:
  - action
  - evidence-2
  - justification
- id: n1
  nonce: '0xd83203d5c62801f2c277324db7ae32a061c405d3'
  is: 0
  says: signer 1 has sent 0 transactions
  for:
  - notes
- id: s2
  call: '0x0b7187ea07d75009f079b1b63b2dec71ccd055bb'
  data: '0x736c0d5b00000000000000000000000033b80a3bdf79b67f9636fc143e731f862f573a85'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x33b80a3bdf79b67f9636fc143e731f862f573a85 is a signer
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: c2
  code: '0x33b80a3bdf79b67f9636fc143e731f862f573a85'
  is: empty
  says: signer 2 has no code
  for:
  - action
  - evidence-2
  - justification
- id: n2
  nonce: '0x33b80a3bdf79b67f9636fc143e731f862f573a85'
  is: 0
  says: signer 2 has sent 0 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-0b7187ea, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified wallet (0.42 ETH): the caller must be a signer but does not count; a payout needs
    two different signers'' ECDSA signatures (required() = 2); no setter. Locks once all but one signer take real
    code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed; it noted ETH leaves by a 2,300-gas transfer, so
    the receiving wallet must accept ETH within that.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transfer itself (code/0xe02d5f04eeb89424076303790a5f14ee1381c62a3e78125466004cf7d09ca9f0.sol:54 requires msg.sender to be a signer) after calling the co-signers' wallets, which vouch for the signatures recovered and checked as unconfirmed signers (lines 67-70); the ETH leaves by a 2,300-gas transfer to arg0 (line 61), the destination the signers sign, so they pick an account that accepts it."
related: []
---

## What happens

This wallet pays out when a signer calls it and two signers' ECDSA signatures approve; the call is no signature, and no function changes signers. A signer whose account takes real code can call but not sign; a delegation still works. Once all but one signer take real code, the 0.42 ETH locks.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x0b7187ea07d75009f079b1b63b2dec71ccd055bb#code) requires a signer as caller, then counts ecrecover'd signer signatures up to required, which is two.
- [A signed transfer](https://etherscan.io/tx/0x3b2f236f2c164119416e403a8f3c86bd64f67b5835709c6287cacb1a188ae5f2) from a signer succeeded; the three signers seen hold no code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Storage: signer mapping slot 0, used-transfer-id mapping slot 1, confirmations mapping slot 2, required slot 3, version slot 4. Six functions: an ETH transfer (0x0e537b8a), an ERC-20 transfer (0xed266490) and four views (confirmations, version, signers, required). Both transfers first require msg.sender to be a signer, check the destination is not zero or the wallet, that the v, r, s arrays match and hold at least required entries, and that the transfer id is unused, which they then mark used. They hash the wallet address, destination, amount and id (with the tag ETHER for ETH), and for each signature call precompile 1 by STATICCALL with all remaining gas, require the recovered address to be a signer that has not yet confirmed this id, record its confirmation and count it. The count starts at zero and must reach required (2), so the caller's call never replaces a signature. The only storage writes at runtime are the used-id and confirmation flags; no function writes the signer mapping or required, and there is no delegatecall or proxy slot.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for a signer: msg.sender must be a signer, but the signature count starts at zero and must still reach two; the call replaces no signature.
- Ruled out: a way to replace signers or upgrade: the dispatcher has six functions and none writes the signer mapping or required.
- Ruled out: signers already with code: the three signers recovered in past transfers are empty accounts at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas, no fixed amount.
- Ruled out: the 27 other addresses running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
