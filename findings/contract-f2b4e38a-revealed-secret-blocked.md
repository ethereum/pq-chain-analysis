---
id: contract-f2b4e38a-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block this contract's claim
status: confirmed
severity: MEDIUM
justification: A blocked claim leaves the deposit to its owner; its one swap so far was between two accounts one
  address funded.
category: voided-by-migration
pattern: PQ-35
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2b4e38a4d507cd29f1d4697f3e25d73123ed187'
  code: bytecode
  code_url: https://etherscan.io/address/0xf2b4e38a4d507cd29f1d4697f3e25d73123ed187#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: funds-loss
action: Stop new swaps on this contract before EIP-8151 activates, and check claim secrets without ecrecover in
  a new one.
evidence_level: bytecode
checks:
- id: generator
  bytecode: '0xf2b4e38a4d507cd29f1d4697f3e25d73123ed187'
  has: 7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798
  says: the code holds the secp256k1 generator's x, the constant of the multiply-by-G use of ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: real-claim
  tx: '0x822d325429dccc5c4a61dd82a927fca7c6c45409aef9d1f73f4b06640244bdc0'
  to: '0xf2b4e38a4d507cd29f1d4697f3e25d73123ed187'
  ok: true
  says: a real claim of 2026-11-08 revealed its secret and succeeded
  for:
  - evidence-1
  - what
- id: secret-is-key
  call: '0x0000000000000000000000000000000000000001'
  data: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798ebaaffcfa4aef0e51a33f6743ad33a5926f9b56c238bffef86de3ee4e7b16455'
  is: '0x000000000000000000000000c830d8fc9465bd943d8c9b22e11a6502feb2533f'
  says: ecrecover(0, 27, gx, secret·gx) for that claim's secret returns 0xc830d8fc, the swap's claim commitment
  for:
  - evidence-1
  - what
- id: key-empty
  code: '0xc830d8fc9465bd943d8c9b22e11a6502feb2533f'
  is: empty
  says: the secret's address holds no code, so whoever has the secret can still give it code
  for:
  - what
- id: contract-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf2b4e38a4d507cd29f1d4697f3e25d73123ed187'
  is: '5000000000000000'
  at: 26371344
  says: the contract held 0.005 ETH before the claim
  for:
  - evidence-2
- id: paid-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb2c94eed207ed990a47cb947595a16e7943b62a6'
  is: '2000000000000000'
  at: 26371344
  says: the claimer held 0.002 ETH before the claim
  for:
  - evidence-2
- id: paid-after
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb2c94eed207ed990a47cb947595a16e7943b62a6'
  is: '6998064040557604'
  at: 26371345
  says: after the claim the claimer held 0.005 ETH more, less its gas
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0xf2b4e38a4d507cd29f1d4697f3e25d73123ed187'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xf2b4e38a4d507cd29f1d4697f3e25d73123ed187'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - justification
- id: no-owner
  call: '0xf2b4e38a4d507cd29f1d4697f3e25d73123ed187'
  fn: owner()(address)
  reverts: true
  says: the contract answers no owner
  for:
  - action
  - justification
- id: fund-owner
  tx: '0x98382a4729285830b3e77ee517874a6af2f8263022bae9674af1ec0b66cad28e'
  to: '0x65d0edda1c96cb6cb44faa012af739ee99fd8ac5'
  ok: true
  says: 0x468713b9 sent the swap's owner, the deployer, 0.008 ETH just before it deployed the contract
  for:
  - justification
  - whose
- id: fund-claimer
  tx: '0x2d69519db910b1a2fe0faf1e127c1d0f9656c58a8f9897370e1f189aba37f210'
  to: '0xb2c94eed207ed990a47cb947595a16e7943b62a6'
  ok: true
  says: the same 0x468713b9 sent the swap's claimer 0.002 ETH four blocks later
  for:
  - justification
  - whose
- id: owner-new
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x65d0edda1c96cb6cb44faa012af739ee99fd8ac5'
  is: '0'
  at: 26370799
  says: the owner held nothing before that funding
  for:
  - justification
  - whose
- id: claimer-new
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb2c94eed207ed990a47cb947595a16e7943b62a6'
  is: '0'
  at: 26370803
  says: the claimer held nothing before that funding
  for:
  - justification
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f2b4e38a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-15, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'moved: An unverified copy of the SwapCreator design: claim 0x5abae2aa checks a revealed secret with ecrecover(0,
    27, gx, secret*gx) against an address commitment, so under EIP-8151 with EIP-7851 whoever sees the secret first
    can give that address real code and the claim fails for good. Moved from PQ-19 to PQ-35 (the row was no signed
    shortcut). Rated MEDIUM, not the author''s CRITICAL: the code cannot change, but the one swap so far was between
    its deployer (the owner) and a claimer that 0x468713b9 funded from empty balances minutes apart and that sent
    their ETH back to it, so only the deployer''s own money is at stake so far; the card asks for CRITICAL if others
    use it. Fix: stop new swaps and check secrets without ecrecover in a new contract. Reader''s corrections after
    the refuter agreed: claim date 2026-11-08 (was 2026-11-02); the refund question answered by simulation (a claim
    after the second timeout reverts TooLate, the owner''s refund 0x00e6e074 opens only after it), whose operator
    with the funding checks; one question left (what the claimer delivers off chain).'
- who: "reader-15"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claim tx 0x822d325429dccc5c4a61dd82a927fca7c6c45409aef9d1f73f4b06640244bdc0: secret\u00b7gx mod n is the s whose ecrecover gives commitment 0xc830d8fc (no code); paid 0.005 ETH; code has gx, no 1271."
  claims: "15d7d5ef848e001ecd44c4f8b719313b249b890bb80e6a7a3a8e633ddba87987"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "aaafe84c05277624f420831fff4cbab1ed22cac601b049d550af17d804916622"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled on the node: the bytecode's ecrecover-vs-commitment check, the real claim that paid the claimer, the empty secret address, and the owner-only refund that opens after the timeout."
  claims: "8e537d5921330ecfb54a5f89f8e3982d48bdead8da3fc3a7e479cc3613d137e1"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settle on the node: the claim's calldata commits to 0xc830d8fc, its secret times gx to that address, the bytecode checks exactly that, and the claim paid the claimer 0.005 ETH."
  claims: "abfba38746f47dcb0ca4659f82dc40034deb724b18c3c3d10f31df0cac605d7a"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by the re-run checks: ecrecover(0,27,gx,secret\u00b7gx) returns the empty commitment address, the real claim paid its sender 0.005 ETH, and no proxy, upgrade or owner path exists."
  claims: "6ca56e9e024135b4522acf6f8931b6ee5af50f2db6f5d4d506136390d469a7a3"
related: []
---

## What happens

Swaps here pay the claimer when it reveals a secret key, checked with ecrecover. Whoever sees that secret first can give its address code, and the claim then fails. No amendment helps: whoever gave the address code gains from the failure, and the answer is empty from code, not gas.

## Evidence

- [A real claim](https://etherscan.io/tx/0x822d325429dccc5c4a61dd82a927fca7c6c45409aef9d1f73f4b06640244bdc0) revealed a secret whose address, given by ecrecover(0, 27, gx, secret·gx), is the swap's claim commitment.
- That claim paid 0.005 ETH from [the contract](https://etherscan.io/address/0xf2b4e38a4d507cd29f1d4697f3e25d73123ed187#code) to the claimer that sent it.

## Reviewer notes

### Mechanism

Unverified code. The claim (0x5abae2aa) takes a swap of nine words (owner, claimer, claim commitment, refund commitment, two timeouts, asset, value, nonce) and a 32-byte secret. Bytecode at offsets 920-1141 calls 0x01 by STATICCALL with all gas, with hash 0, v 27, r the generator's x and s = secret·gx mod n, then requires the result to be non-zero and equal to the commitment. In the claim of 2026-11-08 (block 26,371,345) the swap's value, 0.005 ETH, went to the sender, the swap's claimer. The secret is the private key of the commitment address 0xc830d8fc (no code, nonce 0). Under EIP-7851 whoever learns the secret before the claim lands (the owner, the mempool, a builder) can give that address real code, and the claim reverts from then on. The layout matches the verified SwapCreator (0x377ed3a6). Calls simulated by the reader on the state before that claim (block 26,371,344) with a time override: a claim after the second timeout reverts 0xecdd1c29 (TooLate); the owner's refund (0x00e6e074) reverts 0x65430c1e (NotTimeToRefund) before it and reaches only the secret check (0xabab6bd7, InvalidSecret) after it; another caller's refund reverts 0x30cd7471. So a blocked claim leaves the deposit to the owner's refund after the deadline.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch: the comparison after the precompile call (offsets 1088-1141) only checks non-zero and equality with the commitment.
- Ruled out: an upgrade path: no EIP-1967 implementation slot, no upgradeTo, no owner().
- Ruled out: a sender gas-limit failure: no replay is listed for this code, so none is claimed.
- Ruled out: other people's money at stake: the only swap so far was between the deployer (the swap's owner) and a claimer that one address, 0x468713b9, funded from an empty balance minutes before (tx 0x98382a47, 0x2d69519d); both sent what was left back to it after the claim (tx 0x7e7f0788, 0xedc6d1bb, Blockscout).

- Not established: what the claimer delivers off chain for the claim (a Monero leg, as in SwapCreator).
- Not established: whether parties other than its deployer use this contract; if they do and rely on the secret, the rating re-reads by the quantum-exposure rubric.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
