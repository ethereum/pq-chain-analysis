---
id: gasguzzlers-b4241bb1-rotate-signer-before-migrating
format: 2
title: NFT allowlist mints stop if their signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  name: GasGuzzlers
  code: verified
  code_url: https://etherscan.io/address/0x3a4eb10858cfe0a7761e6a3d5fb405c29c7af249#code
  proxy_of: '0x3a4eb10858cfe0a7761e6a3d5fb405c29c7af249'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe68bc7c216d8d2cae94c871c2a06b4eb5245916c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the designated signer with setDesignatedSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: name
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  fn: name()(string)
  is: TestGuz
  says: the collection is named TestGuz
  for:
  - what
- id: ecdsa
  source: '0x3a4eb10858cfe0a7761e6a3d5fb405c29c7af249'
  file: contracts/utils/GasGuzzlersWhitelist.sol
  lines:
  - 52
  - 55
  has: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
  says: the pass signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3a4eb10858cfe0a7761e6a3d5fb405c29c7af249'
  file: contracts/GasGuzzlersMint.sol
  line: 189
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: earlyAccessMint requires the recovered signer to be the stored designatedSigner (the same line is at 158
    and 220)
  for:
  - evidence-1
  - what
- id: signer
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  fn: designatedSigner()(address)
  is: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  says: the stored signer
  for:
  - what
- id: signercode
  code: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  is: empty
  says: the signer account has no code today
  for:
  - what
- id: setter
  source: '0x3a4eb10858cfe0a7761e6a3d5fb405c29c7af249'
  file: contracts/GasGuzzlersMint.sol
  lines:
  - 313
  - 316
  has: function setDesignatedSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  fn: owner()(address)
  is: '0x314937b7c6168899273491ac9019b58176b8f185'
  says: the owner of the sale
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x314937b7c6168899273491ac9019b58176b8f185'
  is: 50
  says: the owner has sent 50 transactions
  for:
  - evidence-2
  - justification
- id: setterok
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  data: '0xa83e52b40000000000000000000000000000000000000000000000000000000000000001'
  from: '0x314937b7c6168899273491ac9019b58176b8f185'
  is: 0x
  says: setDesignatedSigner called by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
- id: setterno
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  data: '0xa83e52b40000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  reverts_with: 'Ownable: caller is not the owner'
  says: setDesignatedSigner called by anyone else reverts
  for:
  - evidence-2
- id: eawindow
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  fn: EA()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1663823315
  - 1663830015
  - 3
  - 15
  - 55500000000000000
  says: the early access window ended at 1663830015 (2022-09-22)
  for:
  - what
- id: pbwindow
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  fn: PB()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1663848000
  - 1693848000
  - 3
  - 5
  - 500000000000000
  says: the last window, the public sale, ended at 1693848000 (2023-09-04)
  for:
  - notes
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's time is after every window
  for:
  - what
- id: supply
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  fn: totalSupply()(uint256)
  is: '21'
  says: 21 tokens are minted
  for:
  - notes
- id: maxsupply
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  fn: maxSupply()(uint256)
  is: '30'
  says: the cap is 30
  for:
  - notes
- id: ownercap
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  fn: ownerRemainingTokens()(uint256)
  is: '9'
  says: 9 are kept for the owner, so 21 can be sold
  for:
  - notes
- id: soldout
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  data: '0xb81e9b73000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002141fc90f4d8114e8778447d7c19b5992f6a0611000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  reverts_with: Sold out
  says: earlyAccessMint of one token reverts on the supply guard
  for:
  - notes
- id: reopen
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  data: '0x8488b313000000000000000000000000000000000000000000000000000000006afd0da8000000000000000000000000000000000000000000000000000000006b0c4fe8000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x314937b7c6168899273491ac9019b58176b8f185'
  is: 0x
  says: the owner can set a new early access window
  for:
  - what
- id: adminowner
  call: '0xe68bc7c216d8d2cae94c871c2a06b4eb5245916c'
  fn: owner()(address)
  is: '0x314937b7c6168899273491ac9019b58176b8f185'
  says: the ProxyAdmin that can upgrade the proxy is owned by the same account
  for:
  - notes
- id: claim-mints-past-sold-out
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  data: '0xd7ab223a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041e7240b4377b7b53c43309bf8d7527a0c79a3c6ac6b9fa3a6f70c4e2c047f769d612226ef6e3f65a4985cdbdd04c5c2a07ec51894724c94006f84663419e2805e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xb4241bb1f5971cd726111520b51aab6881a4947d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000150': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x000000000000000000000000000000000000000000000000000000000000013e': '0x00000000000000000000000000000000000000000000000000000000ffffffff'
        '0x0000000000000000000000000000000000000000000000000000000000000141': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: 'with the claim window reopened (and price 0), earlyAccessClaim mints although 21 of 21 sellable tokens
    are minted: no supply guard'
  for:
  - notes
- id: claim-no-supply-guard
  source: '0x3a4eb10858cfe0a7761e6a3d5fb405c29c7af249'
  file: contracts/GasGuzzlersMint.sol
  lines:
  - 153
  - 165
  has: require(_amount <= EAclaim.maxAvailable, "EAclaim supply over");
  says: earlyAccessClaim is guarded by EAclaim.maxAvailable only; it has no checkSupply modifier
  for:
  - what
- id: eaclaim-window
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  fn: EAclaim()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1663823315
  - 1663828015
  - 4
  - 5
  - 200000000000000
  says: the claim window ended at 1663828015 (2022-09-22) with 5 claims left
  for:
  - what
- id: bl-window
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  fn: BL()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1663823315
  - 1663830015
  - 3
  - 10
  - 100000000000000
  says: the blacklist window ended at 1663830015 (2022-09-22)
  for:
  - what
- id: ownercap-setter
  call: '0xb4241bb1f5971cd726111520b51aab6881a4947d'
  data: '0xca4001260000000000000000000000000000000000000000000000000000000000000000'
  from: '0x314937b7c6168899273491ac9019b58176b8f185'
  is: 0x
  says: the owner can set the owner cap to 0, freeing 9 tokens for the EA and BL mints
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b4241bb1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the three signed windows (EA, EAclaim, BL) ended on 2022-09-22, not in 2023; only the
    unsigned public sale ended in 2023; what-3: ''the sellable supply is minted'' does not close earlyAccessClaim,
    which has no supply check: with its window reopened it mints past 21 of 21 sold. The card should say: the signed
    windows ended in September 2022; the owner can reopen them (and free supply with setOwnerCap) (the card was
    edited after this answer)'
- who: reader-126, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GasGuzzlers (TestGuz) EIP-1967 proxy (added for removed implementation 0x3a4eb108): three signed
    mints check a pass against the stored designatedSigner with ECDSA (no ERC-1271 path); the live owner replaces
    it with setDesignatedSigner and owns the ProxyAdmin. Dormant: the signed windows ended in September 2022; the
    owner can reopen them and free supply with setOwnerCap. Re-rated LOW to INFORMATIONAL (migration notice). Refuter
    objected to the window dates (2022, not 2023) and to ''sellable supply is minted'' (earlyAccessClaim has no
    supply check); both corrected with its checks; resubmitted and accepted.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: pass ECDSA vs designatedSigner, owner setter, windows ended Sept 2022 and reopenable, setOwnerCap frees supply. Dormant PQ-17 INF fits."
  claims: "0a2a6acfdff8d0caea48fa97e77d6d76470477d02a83cfebded40c751d75c0b2"
related: []
---

## What happens

This test NFT sale mints to allowlisted wallets with a pass one stored key signs with ECDSA. If that key's account takes real code, passes stop working; an EIP-7702 delegation keeps working. The signed windows ended in September 2022; the owner can reopen them and free supply via setOwnerCap.

## Evidence

- [earlyAccessMint](https://etherscan.io/address/0x3a4eb10858cfe0a7761e6a3d5fb405c29c7af249#code) and the other signed mints require the ECDSA signer of the pass to equal designatedSigner.
- [setDesignatedSigner](https://etherscan.io/address/0x3a4eb10858cfe0a7761e6a3d5fb405c29c7af249#code) lets the owner, an account with 50 transactions, replace the signer.

## Reviewer notes

### Mechanism

The proxy delegates to GasGuzzlers. earlyAccessClaim (lines 153-176), earlyAccessMint (183-207) and blackListMint (214-238) each require getSigner(_whitelist) == designatedSigner; getSigner hashes (userAddress, listType) under EIP-712 and returns ECDSAUpgradeable.recover of the 65-byte signature (Whitelist lines 52-55). There is no ERC-1271 branch. designatedSigner is 0x2141fc90..., an account without code. setDesignatedSigner (313-316) is onlyOwner; the owner 0x314937b7... has sent 50 transactions and an eth_call from it succeeds, one from the signer reverts. State at the block: every window has ended (EA and BL to 1663830015, EAclaim to 1663828015, PB to 1693848000; block time 1794969479); totalSupply 21 equals maxSupply 30 minus ownerRemainingTokens 9, so checkSupply reverts 'Sold out' for earlyAccessMint and blackListMint. earlyAccessClaim has no supply modifier but is outside its window. No pause exists. The owner can reopen every guard: setEAconditions, setEAclaimConditions, setBLconditions, setPBconditions, setMaxSupply and setOwnerCap are onlyOwner (an eth_call of setEAconditions from the owner succeeds). Per-wallet limits (buyLimit and register) apply per sale. The ProxyAdmin 0xe68bc7c2..., owned by the same account, can upgrade the proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: getSigner only calls ECDSA recover (Whitelist lines 52-55), and no isValidSignature appears in the source.
- Ruled out: a closed path: the windows ended and the supply is minted, but the live owner can reset windows, maxSupply and ownerRemainingTokens, so the signed mints are dormant, not closed.
- Ruled out: a direct path: publicMint needs no signature but its window ended in 2023; airDrop is owner-only. Both are beside, not instead of, the allowlist.
- Ruled out: an effect with nobody migrating: the recovery uses the OpenZeppelin library with all gas forwarded; no fixed gas amount.
- Ruled out: the 2,300-gas rule: the signer is not the owner; ETH leaves through PaymentSplitter release, which uses sendValue (line 160) with all gas, and the proxy holds 0 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
