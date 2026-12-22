---
id: miladystrategy-30471869-rotate-signer-before-migrating
format: 2
title: Signed buy and sale steps stop if the trusted signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30471869c666e991a35b6916d50d7eb069f35193'
  name: MiladyStrategy
  code: bytecode
  code_url: https://etherscan.io/address/0x30471869c666e991a35b6916d50d7eb069f35193#code
  copies: 1
  upgradeable: 'no'
  admin: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
value:
  usd: 30
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the trusted signer with setTrustedSigner before the account that holds that key moves to real code.
evidence_level: bytecode
checks:
- id: rev-twap
  call: '0x30471869c666e991a35b6916d50d7eb069f35193'
  fn: processTokenTwap(uint256,bytes)()
  args:
  - '99999999999'
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x8baa579f'
  says: processTokenTwap with a junk signature reverts with InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: rev-sale
  call: '0x30471869c666e991a35b6916d50d7eb069f35193'
  fn: processSale(uint256,uint256,bytes)()
  args:
  - '0'
  - '99999999999'
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x8baa579f'
  says: processSale with a junk signature reverts with InvalidSignature
  for:
  - evidence-1
  - what
- id: rev-buy
  call: '0x30471869c666e991a35b6916d50d7eb069f35193'
  fn: createBuyOffer(uint256,uint256,uint256,bytes)()
  args:
  - '1'
  - '1'
  - '99999999999'
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x8baa579f'
  says: createBuyOffer with a junk signature reverts with InvalidSignature
  for:
  - evidence-1
  - what
- id: signer
  call: '0x30471869c666e991a35b6916d50d7eb069f35193'
  fn: trustedSigner()(address)
  is: '0x36aAa286039982456c18Fbb2e0C074Dc1D29B690'
  says: the stored trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x30471869c666e991a35b6916d50d7eb069f35193'
  fn: owner()(address)
  is: '0x36aAa286039982456c18Fbb2e0C074Dc1D29B690'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - what
- id: signer-eoa
  code: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - evidence-2
- id: set-owner
  call: '0x30471869c666e991a35b6916d50d7eb069f35193'
  data: '0x56a1c701000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  is: 0x
  says: the owner can call setTrustedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x30471869c666e991a35b6916d50d7eb069f35193'
  fn: setTrustedSigner(address)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x82b42900'
  says: another caller gets Unauthorized from setTrustedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0x30471869c666e991a35b6916d50d7eb069f35193'
  fn: symbol()(string)
  is: MLDYSTR
  says: the token's symbol is MLDYSTR
  for:
  - notes
- id: tokname
  call: '0x30471869c666e991a35b6916d50d7eb069f35193'
  fn: name()(string)
  is: MiladyStrategy
  says: the contract names itself MiladyStrategy on chain
  for:
  - name
- id: sib-ecdsa
  source: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  file: src/MiladyStrategy.sol
  lines:
  - 1264
  - 1265
  has: if (recovered == address(0) || recovered != trustedSigner) revert InvalidSignature();
  says: in the near-identical verified build, the permit is recovered with ecrecover and must equal trustedSigner
  for:
  - notes
- id: sig-tx
  tx: '0xdbeb32fd4cb98e7ccd3a2aa4cf6deb08331754bf7001f05d8652818ca40647f3'
  to: '0x30471869c666e991a35b6916d50d7eb069f35193'
  ok: true
  says: a signed Seaport buy at this address succeeded
  for:
  - notes
- id: nonce
  nonce: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  min: 356
  says: the owner and signer account is live
  for:
  - notes
- id: twap0
  call: '0x30471869c666e991a35b6916d50d7eb069f35193'
  fn: ethToTwap()(uint256)
  is: '0'
  says: nothing waits to be dripped to stakers
  for:
  - what
- id: nft0
  call: '0x43fa8aeb7eaa2bb74cf1d07281ebebb76a23941c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30471869c666e991a35b6916d50d7eb069f35193'
  is: '0'
  says: it holds no NFT of its collection
  for:
  - what
- id: rev-fulfil
  call: '0x30471869c666e991a35b6916d50d7eb069f35193'
  fn: processBuyFulfillment(uint256,uint256,bytes)()
  args:
  - '1'
  - '99999999999'
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x8baa579f'
  says: processBuyFulfillment with a junk signature reverts with InvalidSignature
  for:
  - what
- id: action-typehash
  bytecode: '0x30471869c666e991a35b6916d50d7eb069f35193'
  has: 71df1b38f043299756358a65dff478b1b66f10bfabc0e72873113e5670cb7bd3
  says: this code holds the ActionPermit typehash
  for:
  - notes
- id: no-buypermit
  bytecode: '0x30471869c666e991a35b6916d50d7eb069f35193'
  has: cc8c8d559f5ebeffc68b54513dae9b712fe00a822215cb036b876ef6c2b8ecc2
  absent: true
  says: 'this code lacks the sibling''s BuyPermit typehash: another build'
  for:
  - notes
- id: no-maxcap
  selector: '0x30471869c666e991a35b6916d50d7eb069f35193'
  fn: setMaxPriceCap(uint256)
  absent: true
  says: this code lacks the sibling's setMaxPriceCap
  for:
  - notes
- id: direct-sale
  call: '0x30471869c666e991a35b6916d50d7eb069f35193'
  fn: sellMiladyDirect(uint256)()
  args:
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xd135e8bd'
  says: 'sellMiladyDirect checks no permit: it stops at NFTNotForSale'
  for:
  - notes
- id: list-other
  call: '0x30471869c666e991a35b6916d50d7eb069f35193'
  fn: listNFTForSale(uint256,uint256)()
  args:
  - '1'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x82b42900'
  says: listNFTForSale is owner-only
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30471869-3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MiladyStrategy (unverified, a different build from the verified sibling 0x05d10c9f): NFT buys,
    sale processing and drips need an ECDSA permit from the trusted signer in slot 12 (six ecrecover calls, all
    gas, no ERC-1271 path); the owner, a live plain account that is also the signer, can replace it with setTrustedSigner.
    LOW -> INFORMATIONAL PQ-17, a candidate on bytecode evidence; drips and sale processing idle (ethToTwap 0, no
    PUNKBITS held). Reader corrections from two refuters: the first asked to state dormancy; the second showed claims
    taken from the sibling''s code did not hold for this build and that direct NFT sales need no permit; the author
    removed the sibling claims and fixed what-1 (answers kept as refute-before-edit.json and refute-before-edit-2.json).
    A third refuter agrees with the final card.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block on this address: permit-gated paths reverting without a permit, the trusted signer equal to the owner without code, the owner-only setTrustedSigner, and the idle state (ethToTwap 0, no NFT held). PQ-17 INFORMATIONAL fits; the card stays a candidate on bytecode evidence."
  claims: "f10ce2ff37171e36df5dd549911f6be63f13352eb4e2a8b3abcaec75073a9973"
related: []
---

## What happens

Its NFT buys, sale processing and drips need a permit from its trusted signer. If that account takes real code, permits fail until the owner sets a new signer; an EIP-7702 delegation still works. Drips and sale processing are idle now: nothing waits to be dripped and it holds no NFT.

## Evidence

- Without a valid permit, processSale, processTokenTwap and createBuyOffer revert with InvalidSignature ([code](https://etherscan.io/address/0x30471869c666e991a35b6916d50d7eb069f35193#code)).
- The [owner](https://etherscan.io/address/0x36aaa286039982456c18fbb2e0c074dc1d29b690), an account without code, is also the trusted signer and can call setTrustedSigner.

## Reviewer notes

### Mechanism

The code is unverified and is a different build from the verified MiladyStrategy at 0x05d10c9f...: it holds the ActionPermit typehash but not the sibling's BuyPermit typehash, and lacks setMaxPriceCap; the sibling is a lead only. Here createBuyOffer, processBuyFulfillment, processSale and processTokenTwap called with a junk 65-byte signature revert InvalidSignature (0x8baa579f). trustedSigner() and owner() are both 0x36aa...b690, an account without code with nonce 356. setTrustedSigner succeeds from the owner and reverts Unauthorized from another caller. Listing (listNFTForSale, owner-only) and direct sales (sellMiladyDirect) check no permit. At the block ethToTwap is 0 and the contract holds no PUNKBITS NFT, so drips and sale processing have nothing to act on; a permitted buy is not shown to be blocked by the fee pool here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a trusted signer with code: in the verified sibling the recovered address is compared directly with trustedSigner; here a junk signature reverts InvalidSignature and isValidSignature answers for the contract's own Seaport orders. Not read in this unverified build's source.
- Ruled out: a closed path: the owner is a live account without code (nonce 356) and can call setTrustedSigner at the block.
- Ruled out: a fixed gas amount: no replay of this address fails under EIP-8151 in the dossier; the scan records no constant gas for the recovery.
- Ruled out: the token's own ERC-20 permit for holders is a separate signed shortcut and is not folded into this notice.
- Ruled out: a buy reserve of twice the reward: that rule is in the sibling build, not shown here, so the card claims no dormancy for buys.
- Ruled out: other copies: the dossier lists none; 0x05d10c9f... and 0xca14db35... run a different build with the same owner and signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
