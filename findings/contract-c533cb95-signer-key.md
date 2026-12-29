---
id: contract-c533cb95-signer-key
format: 2
title: One forged key unlocks everything in this USDT bridge
status: confirmed
severity: LOW
justification: "One key signs, owns and administers the bridge; it can hand its roles to a post-quantum account by direct calls."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26734000
contract:
  address: "0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the admin and owner roles to an account with post-quantum authorisation before users lock USDT."
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"
  has: "4051602081039080840390855afa"
  says: "the one place the code recovers a signature, with all remaining gas"
  for: [what, evidence-1, notes]
- id: token
  call: "0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"
  fn: ERC20Interface()(address)
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: "the bridge is for USDT"
  for: [what, evidence-1]
- id: signer
  call: "0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"
  fn: signers(uint256)(address)
  args: [0]
  is: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  says: "its first signer"
  for: [what, evidence-1, justification, notes]
- id: signer-count
  storage: "0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"
  slot: "0x67"
  is: "0x1"
  says: "the list holds one signer"
  for: [what, evidence-1, notes]
- id: min-signs
  call: "0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"
  fn: minSignsRequired()(uint256)
  is: 1
  says: "one signature is enough"
  for: [what, evidence-1, notes]
- id: owner
  call: "0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"
  fn: owner()(address)
  is: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  says: "the owner, the only account that may send an unlock, is the same account"
  for: [what, evidence-2, justification, notes]
- id: admin
  call: "0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"
  fn: admin()(address)
  is: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  says: "and so is the admin"
  for: [what, evidence-2, justification, action, notes]
- id: key
  code: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  is: empty
  says: "it is a plain key"
  for: [what, justification, notes]
- id: key-used
  nonce: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  min: 28
  says: "it has sent transactions, so its public key can be recovered"
  for: [what, justification, notes]
- id: payout
  call: "0x7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b"
  data: "0x1bbdca650000000000000000000000007b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b0000000000000000000000000000000000000000000000000000000001312d0042424242424242424242424242424242424242424242424242424242424242420000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041f78d5a02a0be40cff763a4c80f99afcb77b155612e96d37e63eed016697e980826496bc145c88179a314c45e64abf596b1a7c36696a1730b665e3877a871fa9b1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa": {"stateDiff": {"0xbeaa351533c36efd78670e29be5a0de887feef4ac7fcfcded0988d3b9759d4bc": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xc8af3be071091e04c50173b69566c079177995421d1a2ce2f966a7b4f9ca3477": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000000000000000000000000000066": "0x0000000000000000000000007b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b", "0x0000000000000000000000000000000000000000000000000000000000000068": "0x0000000000000000000000000000000000000000000000000000000001312d00"}}, "0xdac17f958d2ee523a2206206994597c13d831ec7": {"stateDiff": {"0xccb2c2566f616a4468d11c281ca1a4a3885b40968a835591ea9477863fbc3e3f": "0x0000000000000000000000000000000000000000000000000000000001312d00"}}, "0x7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b": {"code": "0x365f5f375f5f365f5f73c533cb956c7122594fc51a9a1d91d8814c8d0bfa5af1610027575f5ffd5b6348c54b9d60e01b5f525f5f60045f5f73c533cb956c7122594fc51a9a1d91d8814c8d0bfa5af1610056575f5ffd5b6370a0823160e01b5f523060045260205f60245f73dac17f958d2ee523a2206206994597c13d831ec75afa5060205ff3"}}
  is: "0x0000000000000000000000000000000000000000000000000000000001312d00"
  says: "a run with a test key as the signer and a stand-in contract as the owner: one forged signature takes the 20 USDT the bridge was given"
  for: [what, evidence-1, justification, notes]
- id: not-owner
  call: "0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"
  data: "0x1bbdca65000000000000000000000000babababababababababababababababababababa0000000000000000000000000000000000000000000000000000000001312d0042424242424242424242424242424242424242424242424242424242424242420000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041f78d5a02a0be40cff763a4c80f99afcb77b155612e96d37e63eed016697e980826496bc145c88179a314c45e64abf596b1a7c36696a1730b665e3877a871fa9b1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa": {"stateDiff": {"0xbeaa351533c36efd78670e29be5a0de887feef4ac7fcfcded0988d3b9759d4bc": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xc8af3be071091e04c50173b69566c079177995421d1a2ce2f966a7b4f9ca3477": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000000000000000000000000000066": "0x0000000000000000000000007b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b7b", "0x0000000000000000000000000000000000000000000000000000000000000068": "0x0000000000000000000000000000000000000000000000000000000001312d00"}}}
  reverts_with: Not the owner
  says: "sent by any other account, an unlock with the same signature is refused"
  for: [what, evidence-2, justification, notes]
- id: not-signer
  call: "0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"
  data: "0x1bbdca65000000000000000000000000babababababababababababababababababababa0000000000000000000000000000000000000000000000000000000001312d0042424242424242424242424242424242424242424242424242424242424242420000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041f78d5a02a0be40cff763a4c80f99afcb77b155612e96d37e63eed016697e980826496bc145c88179a314c45e64abf596b1a7c36696a1730b665e3877a871fa9b1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  reverts_with: Signature Verification Failed
  says: "sent by the real owner but signed by another key, it is refused"
  for: [what, notes]
- id: change-owner
  call: "0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"
  data: "0xa6f9dae10000000000000000000000007e57000000000000000000000000000000000abc"
  from: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  is: "0x"
  says: "the admin can make another address the owner"
  for: [justification, evidence-2, action, notes]
- id: change-admin
  call: "0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"
  data: "0x8f2839700000000000000000000000007e57000000000000000000000000000000000abc"
  from: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  is: "0x"
  says: "the admin can hand its own role to another address"
  for: [justification, evidence-2, action, notes]
- id: change-other
  call: "0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"
  data: "0xa6f9dae10000000000000000000000007e57000000000000000000000000000000000abc"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: Not the admin
  says: "nobody else can"
  for: [justification, evidence-2, notes]
- id: never-used
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa"]
  is: 0
  says: "it holds no USDT at the block"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One plain key (nonce 28) is owner, admin and sole signer; the admin names a new owner or admin by direct call, others refused; a forged signature takes the 20 USDT in the run. LOW; holds 0, usd 0."
  claims: "203d7ab7d08b384d63931792ec51dc84abc05625859f063820c1eb26a25b1988"
related:
- contract-5bb674ce-forged-claim
---

## What happens

Users lock USDT in this bridge, and its owner unlocks it with an ECDSA signature of a listed signer. One account is the owner, the admin and the only signer. A quantum attacker who recovers that key can sign and send unlocks and take everything locked.

## Evidence

- [The bridge](https://etherscan.io/address/0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa#code) is for USDT and lists one signer, whose one signature is enough. In a run, one forged signature took the 20 USDT it held.
- [The owner](https://etherscan.io/address/0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc) alone may send an unlock. As the admin, the same account can give both roles to another address.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode, a decompilation and runs. lock(uint256) takes a user's USDT and adds it to totalLocked. unlock(address,uint256,bytes32,bytes[]) (0x1bbdca65) takes calls from owner() only, checks that at least minSignsRequired listed signers signed the bytes32 it is given (Ethereum message prefix, ecrecover), and credits the named user, who then takes the USDT with claimTokens(). addSigner, changeSignerStatus, changeMinSignsRequired, changeOwner, changeAdmin and pause are open to admin() only.

Rated LOW (exposure rubric, step 3; the census rule on #209, 2026-12-26: a setting that can name an account is LOW). The signature adds nothing today, because the signer is the owner. The admin can name a new owner and a new admin by direct calls, and nothing in the code limits which: with both roles on post-quantum accounts, a forged signature alone unlocks nothing (`not-owner`). The admin is a plain account, so it has to act before its key can be forged.

No notice (PQ-17) is filed: the admin replaces the signer by a direct call, which patterns.md counts as covered by the amended EIP-8151.

### Checks

- eth_getCode at block 26,734,000: 7,958 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,734,000: 0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc
- Sourcify and Etherscan for 0xc533cb956c7122594fc51a9a1d91d8814c8d0bfa: not verified
- value at block 26,734,000: 0.00 ETH + 0 priced tokens = $0
- Runs: a test key takes the signer's place in the stored list, and a stand-in contract the owner's; the stand-in unlocks and claims in one call.
- Use: Xatu shows one transaction to it, the initialize call in block 26,718,707. It never held USDT at the block read.
- Same deployer and key as contract-5bb674ce, whose signer is fixed in its code.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26734000.
- 2026-12-29: filed for #6288: skylenet found the contract, open for a filer.
