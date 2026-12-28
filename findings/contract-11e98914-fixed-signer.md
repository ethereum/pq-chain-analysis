---
id: contract-11e98914-fixed-signer
format: 2
title: Staking claims stop if their unreplaceable signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the reward claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11e98914caf35d209ad241e0414a81ed5f6a2a91'
  code: bytecode
  code_url: https://etherscan.io/address/0x11e98914caf35d209ad241e0414a81ed5f6a2a91#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 10
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: 'Keep the account that signs claims, also the owner, free of real code: replacing it needs a token contract''s
  signature.'
evidence_level: bytecode
checks:
- id: unstake-runs
  call: "0x11e98914caf35d209ad241e0414a81ed5f6a2a91"
  data: "0x2def6620"
  from: "0x1212121212121212121212121212121212121212"
  override:
    '0x11e98914caf35d209ad241e0414a81ed5f6a2a91':
      stateDiff:
        '0xad4de0dc297784a4a650df1280e98adda4423802dc762f77793ac2d3add68dc4': '0x0000000000000000000000000000000000000000000000000000000000001234'
        '0x446c57554905d878e8913c109ba2a1810dd92f49bdf600abb86de2073ac3c6d7': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xd919fd88d44f6500cd33b534d27e367a950ef5a3':
      stateDiff:
        '0x24f6a2bc53b60c0f3b019a4fc23dd3c949816f1e575e98afe91b37b43e9cf3ac': '0x0000000000000000000000000000000000000000000000000000000000001234'
  is: "0x"
  says: "with a matured request written into storage, a staker takes its LOOT back with unstake(), with no signature"
  for:
  - what
  - notes
- id: unstake-needs
  call: "0x11e98914caf35d209ad241e0414a81ed5f6a2a91"
  data: "0x2def6620"
  from: "0x1212121212121212121212121212121212121212"
  reverts: true
  says: "without such a request the same call is refused"
  for:
  - notes
- id: no-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x11e98914caf35d209ad241e0414a81ed5f6a2a91"
  is: 0
  says: "it holds no ETH"
  for:
  - whose
  - notes
- id: signer
  storage: '0x11e98914caf35d209ad241e0414a81ed5f6a2a91'
  slot: '0x1'
  is: '0x2362a7e92037b91636e4b6383b9c3fead6da9a96'
  says: slot 1, the claim signer, holds 0x2362a7e9
  for:
  - action
  - what
- id: owner
  storage: '0x11e98914caf35d209ad241e0414a81ed5f6a2a91'
  slot: '0x0'
  is: '0x2362a7e92037b91636e4b6383b9c3fead6da9a96'
  says: slot 0, the owner checked by kill and replaceRouter, holds the same account
  for:
  - action
- id: active
  storage: '0x11e98914caf35d209ad241e0414a81ed5f6a2a91'
  slot: '0x7'
  is: '1'
  says: slot 7, the flag that opens claims to everyone, is set
  for:
  - what
- id: mslen
  storage: '0x11e98914caf35d209ad241e0414a81ed5f6a2a91'
  slot: '0x4'
  is: '3'
  says: the key array at slot 4 has three entries
  for:
  - what
- id: ms1
  storage: '0x11e98914caf35d209ad241e0414a81ed5f6a2a91'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19c'
  is: '0xd919fd88d44f6500cd33b534d27e367a950ef5a3'
  says: the second entry of the key array is 0xd919fd88
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tokencode
  code: '0xd919fd88d44f6500cd33b534d27e367a950ef5a3'
  is: contract
  bytes: 4255
  says: the second key is an account with real code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tokensym
  call: '0xd919fd88d44f6500cd33b534d27e367a950ef5a3'
  fn: symbol()(string)
  is: LOOT
  says: that contract is the LOOT token
  for:
  - evidence-2
- id: eoa
  code: '0x2362a7e92037b91636e4b6383b9c3fead6da9a96'
  is: empty
  says: the claim signer has no code at the block
  for:
  - what
- id: live
  nonce: '0x2362a7e92037b91636e4b6383b9c3fead6da9a96'
  min: 2818
  says: the claim signer has sent at least 2,818 transactions
  for:
  - notes
- id: claimrec
  bytecode: '0x11e98914caf35d209ad241e0414a81ed5f6a2a91'
  has: 5b6001805460408051600080825260208201808452899052
  says: the claim signature routine loads slot 1 and builds the ecrecover input
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x11e98914caf35d209ad241e0414a81ed5f6a2a91'
  has: 5afa15801561303f573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff16149050
  says: the routine calls the precompile with all gas and compares the recovered address with slot 1
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x11e98914caf35d209ad241e0414a81ed5f6a2a91'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: claimsel
  selector: '0x11e98914caf35d209ad241e0414a81ed5f6a2a91'
  fn: claimErc20TokenCheck(address,uint256,uint256,bytes32,bytes32,uint8)
  says: the signed token claim is an entry point
  for:
  - evidence-1
  - what
- id: setauth
  bytecode: '0x11e98914caf35d209ad241e0414a81ed5f6a2a91'
  has: 5b5050600180547fffffffffffffffffffffffff00000000000000000000000000000000000000001673ffffffffffffffffffffffffffffffffffffffff9a909a1699909917909855
  says: after the third key's signature matches, setNewAuthority writes the new signer into slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selauth
  selector: '0x11e98914caf35d209ad241e0414a81ed5f6a2a91'
  fn: setNewAuthority(address,uint256,bytes32,bytes32,uint8,bytes32,bytes32,uint8,bytes32,bytes32,uint8)
  says: setNewAuthority takes three signatures
  for:
  - evidence-2
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x11e98914caf35d209ad241e0414a81ed5f6a2a91'
  is: 10000000
  says: the contract holds 10 USDT
  for:
  - notes
- id: "who-sends"
  tx: "0xa7234043bf58ac6e319d8a2f61788754bffc03949ddef4f82ff4934c499d5de3"
  to: "0x11e98914caf35d209ad241e0414a81ed5f6a2a91"
  ok: false
  says: "a claimer, not the key, sent this signed claim in 2021; it failed"
  for:
  - what
  - justification
  - notes
- id: funding
  tx: "0x887ea636c90e377c192d44f8276236490296b37af60be7d276402a26e26b93cc"
  ok: true
  says: "the only token payment in: 10 USDT from the contract's owner, who is also the signer"
  for:
  - whose
  - notes
- id: owner-slot
  storage: "0x11e98914caf35d209ad241e0414a81ed5f6a2a91"
  slot: "0x0"
  is: "0x0000000000000000000000002362a7e92037b91636e4b6383b9c3fead6da9a96"
  says: "the owner"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-11e98914, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified staking contract: claims check one stored ECDSA signer, and replacing it needs signatures
    from all three stored keys, one of which is the LOOT token contract, which cannot sign or call. Moved to fixed-signer,
    PQ-17 INFORMATIONAL: the signer can still sign a payout to itself, so it is a notice. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode shows the claim routine ecrecovers and compares slot 1 (no ERC-1271); slot 1 has one write, in three-signature setNewAuthority; key 2 is the LOOT token contract"
  claims: "df9654991669c503b95089860343ef93c2285f006c672798fa001d8707d4015a"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unstake() runs with no signature (checked); whose=operator backed by no-eth, funding and owner-slot (the 10 USDT is the signer's own); no Questions; all checks ok"
  claims: "a3411379d48c6614429ddd5870315a18c8be7e196804e1f73eb514d913bc3868"
related: []
---

## What happens

This staking contract pays claims that one stored signer approves with ECDSA. If the signer's account takes real code, every claim fails and claimants can't make it vouch: a new signer needs three keys, and one is a token contract. Staked LOOT comes back without a signature.

## Evidence

- The [claim functions](https://etherscan.io/address/0x11e98914caf35d209ad241e0414a81ed5f6a2a91#code) recover the signer with ecrecover and compare it with the stored signer, with no ERC-1271 path.
- Setting a new signer needs all three stored keys; the second is the [LOOT token contract](https://etherscan.io/address/0xd919fd88d44f6500cd33b534d27e367a950ef5a3).

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly. claimErc20TokenCheck, claimEthCheck, claimExtErc20TokenCheck and claimErc721TokenCheck require slot 7 (active) to be set or the caller to be one of the three keys in the array at slot 4, then call one internal routine (offset 0x2fce) that loads slot 1, calls ecrecover on the claim hash (which includes the caller) and compares the result with slot 1; a mismatch reverts. Slot 1 holds 0x2362a7e9, an account with no code and nonce 2818, which is also the owner in slot 0. Slot 1 is written only by setNewAuthority, which requires a timestamp within 300 seconds and three ECDSA signatures recovering, in order, to entries 0, 1 and 2 of slot 4. Entry 1 is 0xd919fd88, the LOOT token contract (4,255 bytes); its disassembly has no CALL, DELEGATECALL, CALLCODE or STATICCALL, so it can neither sign nor call replaceMsAuthority, which lets a key replace only its own entry. transferOwnership and setActive use the same three-key check. The owner's kill() sends only ETH out (SELFDESTRUCT to the owner); tokens leave only by signed claims, or by unstake for staked LOOT. Amended text: claimants need the key's signature and lose the reward claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Ruled out: A live rotation path: setNewAuthority needs a signature that recovers to the LOOT token contract, and that contract has no call opcodes to use replaceMsAuthority; so the root issue is a signer that cannot be replaced, not one to rotate. The contract is not a proxy and has no upgrade path.
- Ruled out: A dormant or closed path: slot 7 is 1, so claims are open, and the signer is an account with no code and nonce 2818. The only recoveries seen are two claim transactions in block range 12,227,545 to 12,227,564 (2021), both reverted.
- Ruled out: A rated issue: the recovery forwards all gas (GAS before STATICCALL), so no gas amount is fixed in the code; no replay is listed for this code.
- Ruled out: A signature others relied on: a claim signature is checked in the same call that pays it, so this is a notice, not a rechecked signature.
- Whose money: no ETH or NFT was ever paid in, and its one token payment is 10 USDT from the owner, also the signer (Etherscan's transfer lists), so every signed claim, in tokens, ETH or NFTs, pays out what the operator chooses to fund. Staked LOOT comes back unsigned: requestUnstake, then unstake.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: whose filled in: the operator funded it.
- 2026-12-28: census reading: unstake was run with no signature, and what the signed claims could pay is stated (#6059).
