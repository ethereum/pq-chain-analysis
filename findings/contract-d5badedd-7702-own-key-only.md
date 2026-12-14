---
id: contract-d5badedd-7702-own-key-only
format: 2
title: 'Account''s own-key claims stop if it takes this unverified logic as real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd5badedd2566b7fd6b05cb560b6d792e00c51fd9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb86f1388634dd973710ea213079864fb8f7fe67d#code
  proxy_of:
  copies: 1
  family: '0x51a2184c5c39b70910a2781717f29b5ba7e99801d4f73640192f8ed6766896f5'
  upgradeable:
  admin:
value:
  usd: 40
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: onchain
checks:
- id: 'deleg'
  code: '0xd5badedd2566b7fd6b05cb560b6d792e00c51fd9'
  is: 'delegation'
  target: '0xb86f1388634dd973710ea213079864fb8f7fe67d'
  says: 'the account''s code is an EIP-7702 delegation to 0xb86f1388634dd973710ea213079864fb8f7fe67d'
  for:
  - what
  - justification
  - evidence-3
- id: 'nonce'
  nonce: '0xd5badedd2566b7fd6b05cb560b6d792e00c51fd9'
  is: 55
  says: 'the account''s nonce is 55'
  for:
  - evidence-3
- id: 'bal'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0xd5badedd2566b7fd6b05cb560b6d792e00c51fd9']
  is: '6388380077143747'
  says: 'the account holds 6388380077143747 wei of ETH'
  for:
  - evidence-3
- id: 'signed'
  tx: '0xeaa1935e406ea22810bfdf9b511155f49b6f6be9593464a3b104e26f84752f28'
  to: '0xd5badedd2566b7fd6b05cb560b6d792e00c51fd9'
  ok: true
  says: 'the claim path 0x40d553fa on the account succeeded'
  for:
  - what
  - evidence-1
  - justification
- id: 'sel'
  bytecode: '0xb86f1388634dd973710ea213079864fb8f7fe67d'
  has: '40d553fa'
  says: 'the delegate dispatches the signed path 0x40d553fa'
  for:
  - evidence-2
- id: 'no1271'
  selector: '0xb86f1388634dd973710ea213079864fb8f7fe67d'
  fn: 'isValidSignature(bytes32,bytes)'
  absent: true
  says: 'the delegate has no ERC-1271 function'
  for:
  - evidence-2
  - notes
- id: 'eip'
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - what
  - justification
  - action
- id: 'eip3607'
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
  - notes
- id: 'deadline-bytes'
  bytecode: '0xb86f1388634dd973710ea213079864fb8f7fe67d'
  has: '42111561006d57604051630407b05b60e31b815260'
  says: 'the code reads the block timestamp, compares it with the deadline and reverts 0x203d82d8 (Expired) when the deadline has passed'
  for:
  - notes
- id: 'domain-typehash-bytes'
  bytecode: '0xb86f1388634dd973710ea213079864fb8f7fe67d'
  has: '7f8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f'
  says: 'the digest is an EIP-712 domain separator built on the EIP712Domain(string,string,uint256,address) type hash'
  for:
  - notes
- id: 'domain-chainid-address-bytes'
  bytecode: '0xb86f1388634dd973710ea213079864fb8f7fe67d'
  has: '4660808201523060a0820152'
  says: 'the code writes CHAINID and ADDRESS into the domain, so the domain binds the chain id and, under the delegation, the account''s own address'
  for:
  - notes
- id: 'digest-prefix-bytes'
  bytecode: '0xb86f1388634dd973710ea213079864fb8f7fe67d'
  has: '61190160f01b'
  says: 'the digest is prefixed 0x1901, the EIP-712 prefix'
  for:
  - notes
- id: 'sig-length-bytes'
  bytecode: '0xb86f1388634dd973710ea213079864fb8f7fe67d'
  has: '60418414'
  says: 'the code requires the signature to be 65 bytes or reverts BadSignature()'
  for:
  - notes
- id: 'signer-recover-bytes'
  bytecode: '0xb86f1388634dd973710ea213079864fb8f7fe67d'
  has: '309060019060a0016020604051602081039080840390855afa'
  says: 'the code pushes ADDRESS and STATICCALLs precompile 1 (ecrecover) with it'
  for:
  - notes
  - what
- id: 'signer-compare-bytes'
  bytecode: '0xb86f1388634dd973710ea213079864fb8f7fe67d'
  has: '602060405103516001600160a01b03161461026f57604051635cd5d233'
  says: 'the code masks the recovered result to an address and reverts 0x5cd5d233 (BadSignature) unless it equals the account''s own address'
  for:
  - notes
  - what
- id: 'payout-recipient-bytes'
  bytecode: '0xb86f1388634dd973710ea213079864fb8f7fe67d'
  has: '4780156103b9575f8d6001600160a01b0316'
  says: 'its ETH balance, when nonzero, is CALLed to the recipient argument; token transfers use transfer (0xa9059cbb) to the same argument'
  for:
  - notes
sources:
  - who: "skylenet:01a26141-617a-72c1-8f0c-f924eb7e9138"
    date: 2026-12-10
    by: ai-assisted
    verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-read every claim from the disassembly and the replayed claim call: signature gate, deadline, recipient choice and wei amount all match; no storage is written."
  claims: "5f81ef220f175a7215e8370a1c454ceff036c4a65d2a2ec4196aca89398e9f8b"
- who: "skylenet:T-01a26390-71bf-73a2-9854-55b4a0e15c37, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles on the node re-read and the runtime: the gate is ecrecover equal to the account itself, no ERC-1271 path, no storage read, and a real claim with a future deadline succeeded."
  claims: "1824dfdf50a35a3bebcac3f9b9a4742e12eb1814ae30b8ba2fc26d7632df8f30"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its claim path pays out only to a recipient when the signature recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [call](https://etherscan.io/tx/0xeaa1935e406ea22810bfdf9b511155f49b6f6be9593464a3b104e26f84752f28) of the claim path paid its recipient; its ecrecover returned the account itself.
- The [delegate](https://etherscan.io/address/0xb86f1388634dd973710ea213079864fb8f7fe67d#code) is unverified bytecode with no ERC-1271 function and no stored signer.
- The [account](https://etherscan.io/address/0xd5badedd2566b7fd6b05cb560b6d792e00c51fd9) delegates to this code, has nonce 55 and holds 6388380077143747 wei of ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0xb86f1388. Its only function, 0x40d553fa, takes a recipient, two id and amount arrays, a deadline and a 65-byte signature over an EIP-712 digest bound to the account; the replayed call's ecrecover returned 0xd5badedd (the account), then the code paid the recipient and moved the listed tokens. The digest is 0x1901, an EIP-712 domain separator (the 0x8b73c3c6 domain type hash, chain id, and the account's address) over a struct hash; the deadline must not have passed, and the recovered signer must equal the account's own address or the call reverts BadSignature. No ERC-1271 selector and no stored signer exist. Under EIP-8151 a delegation keeps recovering; as real code ecrecover returns nothing for it, and EIP-3607 stops it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xb86f1388634dd973710ea213079864fb8f7fe67d)
- Sourcify/Blockscout for the account and the delegate: not verified
- value at block 26,590,000: 6388380077143747 wei of ETH + 0 priced tokens = $40
- Accounts delegated to this code at block 26,590,000: 1 (XATU code diffs from block 26,438,999, each account's latest delegation)
- Replayed 0xeaa1935e406ea22810bfdf9b511155f49b6f6be9593464a3b104e26f84752f28 with cast run -t --quick: its ecrecover returned 0xd5badedd2566b7fd6b05cb560b6d792e00c51fd9, then the call executed
- Disassembled the delegate's runtime at block 26,590,000: the code builds an EIP-712 digest (0x1901, domain separator over the account's address and chain id) and recovers the signer, which must equal the account's own address or it reverts BadSignature; the transfers pay the recipient argument
- Ruled out: an ERC-1271 function (selector absent) and a stored signer in the delegate's dispatch

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: confirmed by parithosh:01a25fd0-9680 (Zhipu GLM): re-read every claim at block 26,590,000 from the delegate's disassembly and the replayed claim call; the signature gate, deadline and recipient checks hold as claimed.
- 2026-12-11: checks added for the disassembly; v and storage wording corrected.
