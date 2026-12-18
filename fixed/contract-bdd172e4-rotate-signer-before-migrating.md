---
id: contract-bdd172e4-rotate-signer-before-migrating
format: 2
title: Fleeboys presale signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Presale mints fail only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  code: bytecode
  code_url: https://etherscan.io/address/0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7fe4753d837279ca1078d8b890893434e0908d20'
value:
  usd: 2382
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set a new presale signer with setSignerWallet before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  has: 6020604051602081039080840390855afa15801561136f573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff16601460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614
  says: the address returned by the ecrecover call is compared with the address stored in slot 0x14 (signerWallet)
  for:
  - evidence-1
  - justification
  - what
- id: mint-check
  bytecode: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  has: 5b82828261214c338484846112d6565b61215557600080fd5b
  says: mintPresale passes the caller and the signature to the check and reverts when it fails
  for:
  - evidence-1
  - what
- id: signer
  call: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  fn: signerWallet()(address)
  is: '0xf397a767f81ccf8b36f508c6e876bdee7a78c4f1'
  says: the stored presale signer
  for:
  - action
  - what
- id: signer-code
  code: '0xf397a767f81ccf8b36f508c6e876bdee7a78c4f1'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: phase
  call: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  fn: phase()(uint8)
  is: 2
  says: the sale is in its public phase at the block
  for:
  - what
- id: guard
  bytecode: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  has: 5b6002808111156122aa577f4e487b7100000000000000000000000000000000000000000000000000000000600052602160045260246000fd5b600b60149054906101000a900460ff1660028111156122f2577f4e487b7100000000000000000000000000000000000000000000000000000000600052602160045260246000fd5b141561233e576000612339576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401612330906149ec565b60405180910390fd
  says: mintPresale reverts when the phase is 2, the public sale
  for:
  - what
- id: guard-text
  bytecode: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  has: 43616e6e6f742063616c6c206d696e7450726573616c65207768696c65206f6e
  says: the code holds the reason 'Cannot call mintPresale while on' (Public Sale)
  for:
  - what
- id: pre-code
  bytecode: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  has: 6001600b60146101000a81548160ff02191690836002811115611fb5
  says: enablePresale writes phase 1 into slot 0x0b
  for:
  - what
- id: reopen
  call: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  fn: enablePresale()()
  from: '0x7fe4753d837279ca1078d8b890893434e0908d20'
  is: null
  says: the owner can switch the sale back to presale at the block
  for:
  - what
- id: owner
  call: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  fn: owner()(address)
  is: '0x7fe4753d837279ca1078d8b890893434e0908d20'
  says: the contract's owner
  for:
  - notes
- id: owner-nonce
  nonce: '0x7fe4753d837279ca1078d8b890893434e0908d20'
  is: 44
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: set-code
  bytecode: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  has: 5b612410612aca565b73ffffffffffffffffffffffffffffffffffffffff1661242e611a4e565b73ffffffffffffffffffffffffffffffffffffffff1614612484576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161247b90614bac565b60405180910390fd5b80601460006101000a81548173ffffffffffffffffffffffffffffffffffffffff0219169083
  says: setSignerWallet checks that the caller is the owner, then writes the new signer into slot 0x14
  for:
  - action
  - evidence-2
  - justification
- id: set-guard
  call: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  fn: setSignerWallet(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone but the owner is refused
  for:
  - evidence-2
  - justification
- id: set-owner
  call: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  fn: setSignerWallet(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x7fe4753d837279ca1078d8b890893434e0908d20'
  is: null
  says: the owner can replace the signer at the block
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  call: '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  fn: withdrawMoney()()
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner withdraws the ETH the contract holds
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9'
  is: 1320000000000000000
  says: the contract holds 1.32 ETH of sale proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bdd172e4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Fleeboys NFT (unverified): the presale mint accepts only a signature from the key in signerWallet,
    no ERC-1271 path; the owner, a live EOA, can replace it with setSignerWallet and reopen the presale: migration
    notice, INFORMATIONAL (PQ-17), down from the study''s LOW. The public sale is open now. Bytecode evidence, a
    candidate; the refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the ecrecover result with slot 0x14 in mintPresale; phase 2 closes presale but the owner's enablePresale eth_call succeeds; setSignerWallet is owner-only"
  claims: "605b5b75fc0764c428dd5585d569c2c9c7c5a7800132b6e2cf6fb7e8cfe43e66"
related: []
---

## What happens

This NFT sells presale mints only to callers who bring an ECDSA signature of the stored signer key. The presale is closed at this block, as the sale is public, but the owner can reopen it. If the signer's account takes real code, presale mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9#code) refuses a presale mint unless the address recovered from the signature equals the stored signer.
- [setSignerWallet](https://etherscan.io/address/0xbdd172e4f5a3728aef683fd62bd3472c60aadbc9#code) lets the owner replace the signer; other callers are refused.

## Reviewer notes

### Mechanism

mintPresale(uint256,uint8,bytes32,bytes32) (selector 0xcf388e9e, body at 0x213d) first calls the internal isValidAccessMessage(msg.sender, v, r, s) (0x12d6) and reverts with no reason when it returns false. That function hashes abi.encodePacked(address(this), msg.sender), adds the Ethereum Signed Message prefix, calls the ecrecover precompile (address 1, STATICCALL with all gas) and compares the result with the address in slot 0x14 (signerWallet). There is no ERC-1271 call. mintPresale then requires the phase (slot 0x0b, byte 20) to be non-zero and reverts with 'Cannot call mintPresale while on Public Sale' when it is 2. At the block phase() is 2 (public sale), so the signed path is off. enablePresale() writes phase 1 and enablePublicSale() writes 2; both are owner-only (Ownable check through the meta-transaction-aware _msgSender). setSignerWallet(address) is owner-only and writes slot 0x14. The owner 0x7fe4...8d20 is an EOA with nonce 44; eth_call of enablePresale and setSignerWallet from it succeeds at the block. The contract holds 1.32 ETH of sale proceeds; withdrawMoney is owner-only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code contains neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a closed-for-good presale: the phase is public at the block, but the owner (an EOA that has sent 44 transactions) can call enablePresale, which an eth_call from it at the block accepts.
- Ruled out: a signer that already has code: the signer address has no code at the block and has never sent a transaction (its signatures are made off chain).
- Ruled out: executeMetaTransaction (0x0c53c51c) also recovers an ECDSA signature, but of the user who acts, not of the stored signer; that is a separate signed-shortcut issue and not part of this card.
- Ruled out: the dossier's example transaction 0x201aacdc... called mintPresale but failed (status 0), so it is not cited as evidence of a working presale.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
