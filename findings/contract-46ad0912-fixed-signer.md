---
id: contract-46ad0912-fixed-signer
format: 2
title: 'Phancy Pets: its claim signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  code: bytecode
  code_url: https://etherscan.io/address/0x46ad09128edd50208670a8a3a95c83116d79dc6f#code
  copies: 4
  family: '56b6c8d6807efa3d82b0e9f0c4aaa74b'
  upgradeable: 'no'
  admin: '0x91582cb98902b5d14bd89ba69c85bfef4613b448'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a new contract with a replaceable signer before it
  takes code.
evidence_level: bytecode
checks:
- id: name
  call: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  fn: name()(string)
  is: Phancy Pets
  says: the collection's name is Phancy Pets
  for:
  - what
- id: recover
  bytecode: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  has: 60a0016020604051602081039080840390855afa
  says: the claim recovers signatures with ECDSA through the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: cmp16
  bytecode: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  has: 6010549091506001600160a01b0316
  says: the recovered address is compared with the address kept in storage slot 16
  for:
  - evidence-1
  - what
- id: reason
  bytecode: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  has: 756e61626c6520746f20766572696679207369676e6174757265
  says: the claim reverts 'unable to verify signature' when the recovery does not match
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  slot: '0x10'
  is: '0x0000000000000000000000001a0e0df2c3a4c64183b286d1e8fb481c66213dca'
  says: the key kept in slot 16 is 0x1a0e0df2c3a4c64183b286d1e8fb481c66213dca
  for:
  - action
  - evidence-2
  - justification
  - what
- id: getter
  call: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  data: '0xe18c7260'
  is: '0x0000000000000000000000001a0e0df2c3a4c64183b286d1e8fb481c66213dca'
  says: a public getter returns that same address
  for:
  - evidence-2
- id: claim-ok
  call: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  data: '0xcf503460000000000000000000000000a6373078965435bb9181acb5e54d28cd67f8113f0000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000014b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041aa0a5c9084f982f26cdd0da0b55a1dda85f4e0677e1ce3893214d809729de22928b8df37096c6c9d03dab4270abcbf1fadcdd58e88f7c0985b51d63d0a5c97391b'
  is: 0x
  says: a real claim carrying that key's signature goes through at the block
  for:
  - evidence-1
  - evidence-3
  - what
- id: claim-bad
  call: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  data: '0xcf503460000000000000000000000000a6373078965435bb9181acb5e54d28cd67f8113f0000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000014b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ab0a5c9084f982f26cdd0da0b55a1dda85f4e0677e1ce3893214d809729de22928b8df37096c6c9d03dab4270abcbf1fadcdd58e88f7c0985b51d63d0a5c97391b'
  reverts_with: unable to verify signature
  says: a signature that recovers another address is refused
  for:
  - evidence-1
  - what
- id: supply
  call: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  fn: totalSupply()(uint256)
  is: 50
  says: 50 tokens are minted
  for:
  - what
- id: cap
  call: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  fn: collectionSize()(uint256)
  is: 10000
  says: the collection is capped at 10,000
  for:
  - what
- id: paused
  call: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: no-1271
  bytecode: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: no-store
  bytecode: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  has: '601055'
  absent: true
  says: no code path stores to slot 16 in the form the compiler emits
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-set-signer
  selector: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  fn: setSigner(address)
  absent: true
  says: there is no setSigner function
  for:
  - evidence-2
  - justification
  - what
- id: no-set-signer-address
  selector: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  fn: setSignerAddress(address)
  absent: true
  says: there is no setSignerAddress function
  for:
  - what
- id: no-set-whitelist-signer
  selector: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  fn: setWhitelistSigner(address)
  absent: true
  says: there is no setWhitelistSigner function
  for:
  - what
- id: signer-eoa
  code: '0x1a0e0df2c3a4c64183b286d1e8fb481c66213dca'
  is: empty
  says: the key's account has no code now, so an ECDSA key controls it
  for:
  - action
- id: owner-admin
  call: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  data: '0x91d14854000000000000000000000000000000000000000000000000000000000000000000000000000000000000000091582cb98902b5d14bd89ba69c85bfef4613b448'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner holds the default admin role
  for:
  - what
- id: grant
  call: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a600000000000000000000000091582cb98902b5d14bd89ba69c85bfef4613b448'
  from: '0x91582cb98902b5d14bd89ba69c85bfef4613b448'
  is: 0x
  says: the owner can grant the minter role
  for:
  - what
- id: airdrop-role
  call: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  data: '0x672434820000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: require minter permission
  says: airdrop is gated on the minter role
  for:
  - what
- id: tx
  tx: '0xdfb1f288e02cf8334eadb53c78ed36a12874417bda5363ce487ddf1e349d86dd'
  to: '0x46ad09128edd50208670a8a3a95c83116d79dc6f'
  ok: true
  says: a real claim with that key's signature succeeded
  for:
  - evidence-3
  - what
- id: "who-sends"
  tx: "0xdfb1f288e02cf8334eadb53c78ed36a12874417bda5363ce487ddf1e349d86dd"
  to: "0x46ad09128edd50208670a8a3a95c83116d79dc6f"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-46ad0912, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Phancy Pets: the row''s issue is wrong — the claim''s signer is fixed in storage slot 16 and no
    function writes it, so the finding is fixed-signer, not rotate-signer-before-migrating. Filed as contract-46ad0912-fixed-signer
    (candidate, unverified code). The claim recovers with ECDSA and accepts only the slot-16 key, a real 2022 claim
    still succeeds at the block while a one-byte change reverts, and no store targets slot 16 and no setter selector
    exists. The owner keeps the airdrop path. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the claim's recovery is compared with the key in storage slot 16 (bytecode cmp16, signer), a real signed claim still succeeds while a one-byte change reverts, and no store targets slot 16 and no setter selector exists."
  claims: "43f03d32525a4529f6fe027f74218a5a8adde0de029f78b46cf6afaf6f88adcb"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: the claim recovers with ECDSA and requires the address in slot 16 (a real claim with that key succeeds, a tampered one reverts 'unable to verify signature'), no code path stores to slot 16 and the setSigner selectors are absent, the key's account has no code, and the owner keeps the airdrop path (50 of 10,000 minted, not paused)."
  claims: "43f03d32525a4529f6fe027f74218a5a8adde0de029f78b46cf6afaf6f88adcb"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 23 checks re-ran ok; the claim needs the key in slot 16, which nothing writes; no funds held (usd 0), the owner can airdrop, and claimants cannot make it vouch."
  claims: "03554a7754f8426fda60e740fc5f72300ec1f5bb5d058bb7a5430a5c272ace93"
related: []
---

## What happens

Phancy Pets mints through a claim signed by one key it keeps in storage. No function changes that key; if its account takes real code the claim stops accepting signatures. Claimants cannot make it vouch. The claim is open at 50 of 10,000 tokens; the owner can still mint by airdrop.

## Evidence

- [The claim](https://etherscan.io/address/0x46ad09128edd50208670a8a3a95c83116d79dc6f#code) recovers each signature with ECDSA and accepts only the address in slot 16; a changed signature reverts.
- [0x1a0e…3dca](https://etherscan.io/address/0x1a0e0df2c3a4c64183b286d1e8fb481c66213dca) is the key the claim needs, and no function writes it.
- [A claim](https://etherscan.io/tx/0xdfb1f288e02cf8334eadb53c78ed36a12874417bda5363ce487ddf1e349d86dd) with that key's signature went through, and the same call still succeeds.

## Reviewer notes

### Mechanism

Unverified code (13,514 bytes): ERC-721A with AccessControl, Ownable, Pausable and ReentrancyGuard. The dispatcher has 44 entries; the claim is selector 0xcf503460, claim(address,uint256,uint256,uint256,bytes). It requires the contract not paused, a quantity within maxPerMint (50), totalSupply + quantity <= collectionSize (10,000) and a check on the recipient's claimedAmount, then hashes abi.encodePacked(recipient, the two uint256 arguments after the quantity, chainid) under the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA (STATICCALL to precompile 1) and requires the result to equal the address in storage slot 16, reverting 'unable to verify signature' otherwise. Slot 16 is only read: by the getter 0xe18c7260 and by the claim. The 30 SSTOREs write the ERC-721 ownership and approval data, reentrancy status (slot 9), roles (0x0a), paused (0x0b), claimedAmount (0x11), the claim counter (0x12) and the name, symbol and base URI strings; no store targets slot 16, and the code has no DELEGATECALL, CALLCODE, CREATE or SELFDESTRUCT. The owner holds DEFAULT_ADMIN_ROLE and can grant itself MINTER_ROLE, so airdrop stays available. Under EIP-8151 the recovery returns nothing for an account with real code, so the claim reverts; an EIP-7702 delegation still recovers. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: the row's earlier placement as rotate-signer-before-migrating: its note says grantRole and revokeRole replace the signer, but those write role grants (slot 0x0a); the key the claim uses, slot 16, has no writer in the code.
- Ruled out: a setter or upgrade for the key: all 44 dispatch entries were read, no store targets slot 16, and the code has no DELEGATECALL, CALLCODE, CREATE or SELFDESTRUCT; the contract is not a proxy.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL that forwards all gas, so this is not a gas-limit finding.
- Ruled out: a second signature path: the claim is the only ecrecover; airdrop (minter role) mints without a signature, so the collection is not frozen, but a user's voucher can no longer be redeemed by the user.
- Ruled out: the three other addresses that run this code: they are their own rows; this card is this address's own state.
- Ruled out: dormancy: the contract is not paused, 9,950 tokens are unminted and the real claim calldata still succeeds, so the signed path is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
