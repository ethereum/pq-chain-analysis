---
id: contract-56c58311-rotate-signer-before-migrating
format: 2
title: NFT sales stop if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can install a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  name: "UG_NFT_Burn"
  code: verified
  code_url: https://etherscan.io/address/0x56c583119657591cda861ee633ecb7d1dedb26ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x75989893bfa48f54e59a6f3020fed3878cc8bad9'
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new signer with setAuthorizedSigner before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  fn: authorizedSigner()(address)
  is: '0x6795678693e96eebcf4e889a237a82fe1cfb5d79'
  says: the stored signer key at the block
  for:
  - evidence-2
- id: signer-eoa
  code: '0x6795678693e96eebcf4e889a237a82fe1cfb5d79'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: owner
  call: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  fn: owner()(address)
  is: '0x75989893bfa48f54e59a6f3020fed3878cc8bad9'
  says: the owner at the block
  for:
  - evidence-3
- id: owner-eoa
  code: '0x75989893bfa48f54e59a6f3020fed3878cc8bad9'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - justification
- id: owner-live
  nonce: '0x75989893bfa48f54e59a6f3020fed3878cc8bad9'
  min: 522
  says: the owner has sent transactions
  for:
  - evidence-3
- id: nft
  call: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  fn: nftContract()(address)
  is: '0x018602173a73ad5a9117f9ef9e250c4d23539a1c'
  says: the NFT contract the sales move tokens of
  for:
  - what
- id: nft-name
  call: '0x018602173a73ad5a9117f9ef9e250c4d23539a1c'
  fn: name()(string)
  is: underground
  says: the NFT collection is named underground
  for:
  - what
- id: cmp
  bytecode: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  has: 60025f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461040a57
  says: the recovered address is compared with the signer in slot 2, and the sale reverts otherwise
  for:
  - evidence-2
  - justification
  - what
- id: sig
  bytecode: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  has: 5b90505b6001878285856040515f815260200160405260405161084f94939291906110be565b6020604051602081039080840390855afa158015
  says: the signature is recovered by a STATICCALL to the ecrecover precompile at address 1 with all remaining gas
  for:
  - evidence-2
  - justification
  - what
- id: prefix
  bytecode: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash is wrapped in the Ethereum signed-message prefix, as an ECDSA personal signature
  for:
  - what
- id: no1271
  bytecode: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - what
- id: setter
  bytecode: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  has: 5b61060f6106fb565b8060025f6101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: setAuthorizedSigner passes the owner check and writes its argument to slot 2, the signer
  for:
  - action
  - evidence-3
  - justification
- id: set-ok
  call: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  data: '0xd279b0ca0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x75989893bfa48f54e59a6f3020fed3878cc8bad9'
  is: ''
  says: the owner can call setAuthorizedSigner at the block
  for:
  - action
  - evidence-3
  - justification
- id: set-deny
  call: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  data: '0xd279b0ca0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6795678693e96eebcf4e889a237a82fe1cfb5d79'
  reverts_with: '0x118cdaa7'
  says: any other account, the signer included, is refused as unauthorized
  for:
  - action
  - evidence-3
- id: withdraw
  bytecode: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  has: 5b6101ab6106fb565b5f5f6101b56105bb565b73ffffffffffffffffffffffffffffffffffffffff1647
  says: withdraw passes the owner check and sends the contract's whole balance to the owner
  for:
  - whose
- id: withdraw-deny
  call: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  data: '0x3ccfd60b'
  from: '0x6795678693e96eebcf4e889a237a82fe1cfb5d79'
  reverts_with: '0x118cdaa7'
  says: only the owner can withdraw what the contract holds
  for:
  - whose
- id: sale-tx
  tx: '0x046c100150fd983d1407c7b40a0dcb27db5c8ca20e7943240ea66b224c87d595'
  to: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  ok: true
  says: a real call to this contract succeeded in November 2025
  for:
  - evidence-1
  - what
- id: sale-event
  logs: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  topic: '0x1c160085c6c681cba91f2716f19140746e70d44cc808d5e95a6f2c085a076031'
  from: 23836168
  to: 23836168
  count: 1
  has: 00000000000000000000000000000000000000000000000000000000000000b0
  says: the sale event, emitted only after the signature check and the transfer, for token 176
  for:
  - evidence-1
  - what
- id: sale-transfer
  logs: '0x018602173a73ad5a9117f9ef9e250c4d23539a1c'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000155e45e90841eab750d5deb3b530665e3d22526c'
  - '0x00000000000000000000000075989893bfa48f54e59a6f3020fed3878cc8bad9'
  from: 23836168
  to: 23836168
  count: 1
  says: token 176 moved from the seller to the owner in that sale
  for:
  - evidence-1
  - what
- id: sig-still-valid
  call: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  data: '0x51aee1c600000000000000000000000000000000000000000000000000000000000000b0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000012363331313937303830373237303630353230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415aa0c70bc17b31bce20e68410f7688ddbf141ecc9d0ab8ff2b52d7452bad6aac543d9392542185e11d9de18c373b2ebbfcd8bcfa888594d1d5df5da5d177cfda1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x155e45e90841eab750d5deb3b530665e3d22526c'
  reverts_with: 'ERC721: caller is not token owner or approved'
  says: at the block the stored signer's real signature still passes the check; the call fails only in the NFT transfer
  for:
  - evidence-2
- id: sig-bound
  call: '0x56c583119657591cda861ee633ecb7d1dedb26ed'
  data: '0x51aee1c600000000000000000000000000000000000000000000000000000000000000b0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000012363331313937303830373237303630353230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415aa0c70bc17b31bce20e68410f7688ddbf141ecc9d0ab8ff2b52d7452bad6aac543d9392542185e11d9de18c373b2ebbfcd8bcfa888594d1d5df5da5d177cfda1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x75989893bfa48f54e59a6f3020fed3878cc8bad9'
  reverts_with: Invalid signature
  says: the same signature from another sender is refused, so the signed message binds the seller
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56c58311, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT handover contract: hands an underground NFT to its owner only on an ECDSA signature
    from one stored signer; the live owner (522 txs) replaces it with setAuthorizedSigner. PQ-17, INFORMATIONAL
    (re-rated from LOW), candidate on bytecode; operator''s funds. Refuter agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the ecrecover of the prefixed hash with slot 2 (signer, an EOA), has no 1271 path; setAuthorizedSigner is owner-gated (0x6fb, error 0x118cdaa7) and set-ok passes from the owner EOA"
  claims: "3dc5cf8bf39361038a89ab273a7e5718ac2df0b36c5dd921686d52b1474b325c"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the stored signer's owner-bound recovery with a still-valid real signature, the owner-only setter exercised both ways and the recorded sale are checked at the block"
  claims: "661b2486ad45542adff51d0b1bccf578febbbc5116eef9536824d3ed8a4af986"
related: []
---

## What happens

This contract moves a holder's NFT from the underground collection to its owner when the holder brings an ECDSA signature of one stored signer key. If that signer's account takes real code, sales are refused; an EIP-7702 delegation keeps working.

## Evidence

- [A sale in November 2025](https://etherscan.io/tx/0x046c100150fd983d1407c7b40a0dcb27db5c8ca20e7943240ea66b224c87d595) passed the signature check and sent token 176 to the owner.
- [The code](https://etherscan.io/address/0x56c583119657591cda861ee633ecb7d1dedb26ed#code) compares the recovered address with the stored signer and has no ERC-1271 path.
- [The owner](https://etherscan.io/address/0x75989893bfa48f54e59a6f3020fed3878cc8bad9), an account without code, can replace the signer with setAuthorizedSigner.

## Reviewer notes

### Mechanism

The code is not verified; this reading is from the bytecode. sellNFT(uint256,string,bytes) reverts with 'No authorized signer set' when slot 2 is zero, hashes the caller and the token id, wraps the hash in the Ethereum signed-message prefix, recovers the signer through the ecrecover precompile (STATICCALL to address 1 with all gas) and requires the result to equal the address in slot 2 ('Invalid signature'). It then calls safeTransferFrom(caller, owner(), tokenId) on the NFT contract in slot 1, sends a call to the caller and emits its sale event. setAuthorizedSigner(address) passes the Ownable owner check and writes its argument to slot 2. withdraw() is owner-only and sends the whole balance to the owner. At the block slot 2 holds 0x6795678693e96eebcf4e889a237a82fe1cfb5d79, an account with no code; the owner 0x75989893bfa48f54e59a6f3020fed3878cc8bad9 has no code and has sent 522 transactions. A call at the block with the November 2025 sale's own signature and sender passes the signature check and reverts only in the NFT transfer, because the owner now holds that token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the selector 0x1626ba7e does not appear in the bytecode, and the only STATICCALL is the recovery.
- Ruled out: an unset or replaced key: authorizedSigner() returns 0x6795678693e96eebcf4e889a237a82fe1cfb5d79 and a real signature from it still passes the check at the block.
- Ruled out: an unreachable setter: setAuthorizedSigner succeeds when called from the owner, an account without code, and reverts with OwnableUnauthorizedAccount from any other account.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so nothing breaks under the change with nobody migrating; no replay is listed for this code.
- Ruled out: a signature another party holds and acts on later: the signed sale is checked once, at the moment the holder sells, so this is a notice and not a rated finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
