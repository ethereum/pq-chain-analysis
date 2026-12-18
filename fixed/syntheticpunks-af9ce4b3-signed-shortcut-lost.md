---
id: syntheticpunks-af9ce4b3-signed-shortcut-lost
format: 2
title: Synthetic Punk claims by signature stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed claim; a direct claim and a transfer
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  name: SyntheticPunks
  code: verified
  code_url: https://etherscan.io/address/0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 253
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Claim your punk before your account takes real code; after that, call claim from it and pass the punk on
  with transferFrom.
evidence_level: source
checks:
- id: name
  call: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  fn: name()(string)
  is: Synthetic CryptoPunks
  says: the token's name is Synthetic CryptoPunks
  for:
  - what
- id: price
  call: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  fn: claimPrice()(uint256)
  is: '20000000000000000'
  says: a claim costs 0.02 ETH
  for:
  - action
  - what
- id: message
  call: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  fn: claimMessage()(string)
  is: Message to claim Synthetic Punk
  says: the signed message is a fixed text
  for:
  - what
- id: claim-body
  source: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  file: contracts/SyntheticPunks.sol
  lines:
  - 87
  - 90
  has: _safeMint(msg.sender, getTokenID(msg.sender));
  says: claim mints the caller's own punk for the price, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: claimother-body
  source: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  file: contracts/SyntheticPunks.sol
  lines:
  - 97
  - 102
  has: _safeMint(msg.sender, getTokenID(_signer));
  says: claimOther mints the signer's punk to the caller after the signature check
  for:
  - evidence-1
  - what
- id: verify-eq
  source: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  file: contracts/SyntheticPunks.sol
  line: 410
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address must equal the signer named in the call
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  file: contracts/SyntheticPunks.sol
  line: 420
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: transfer-body
  source: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  file: '@rari-capital/solmate/src/tokens/ERC721.sol'
  lines:
  - 69
  - 91
  has: ownerOf[id] = to;
  says: transferFrom moves a punk from its owner to any recipient
  for:
  - action
  - evidence-3
  - justification
- id: safemint
  source: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  file: '@rari-capital/solmate/src/tokens/ERC721.sol'
  lines:
  - 180
  - 188
  has: ERC721TokenReceiver(to).onERC721Received(msg.sender, address(0), id, "") ==
  says: a minting caller with code must answer onERC721Received
  for:
  - action
- id: tx
  tx: '0x48b1ee8be24e8083d20843f145de1d2e4dce290b45f39b986ee4e70dbb93aef3'
  to: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  ok: true
  says: a claimOther call to this address succeeded
  for:
  - evidence-2
- id: owner-of
  call: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  fn: ownerOf(uint256)(address)
  args:
  - '948048272117990330613124053750054713454075889647'
  is: '0x9885a84930E3C8c865A1D3dEBDC204F990BaB7C3'
  says: the punk of the signing address 0xa60f…c7ef belongs to the account that sent the claim
  for:
  - evidence-2
- id: sig-ok
  call: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  fn: verify(address,string,bytes)(bool)
  args:
  - '0xa60ff46e742d9db3a1bb0a7a83108dc83cb8c7ef'
  - Message to claim Synthetic Punk
  - '0x9f90b912a0a459370e76fa9d7c858d077f3680d6e36576ffe83ae2e5a2dec55d4262f43f157db088524a694bd082f1850aab66082666116fc19a0db2eb4afe2d1c'
  is: 'true'
  says: the signature in that transaction is 0xa60f…c7ef's own signature of the claim message
  for:
  - evidence-2
- id: withdraw-body
  source: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  file: contracts/SyntheticPunks.sol
  line: 112
  has: payable(withdrawAddress).transfer(address(this).balance);
  says: the ETH held can go only to withdrawAddress
  for:
  - whose
- id: withdraw-to
  call: '0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf'
  fn: withdrawAddress()(address)
  is: '0xf5a1635d136F53d3518F38B163CcCcDaeAd78EbA'
  says: the fees go to this fixed address
  for:
  - whose
- id: withdraw-code
  code: '0xf5a1635d136f53d3518f38b163ccccdaead78eba'
  is: contract
  says: the fee recipient is a contract
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-af9ce4b3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SyntheticPunks (verified): claimOther accepts only the claimed address''s ECDSA signature (no ERC-1271),
    with no owner, pause, window, cap or setter; the holder can claim() directly and transferFrom the punk. Open
    path. PQ-19, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SyntheticPunks (verified): claimOther accepts only the claimed address's ECDSA signature (no ERC-1271), with no owner, pause, window, cap or setter; the holder can claim() directly and transferFrom..."
  claims: "bb53bab16053851da76eb94a5f1bceb54d2d2b73e8cbf18999cae78428631965"
- who: "skylenet:T-01a260d3-9ae5-755b-8608-cd8613e294f0, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SyntheticPunks: claimOther needs the signer's ECDSA and has no ERC-1271; claim and transferFrom are the direct paths, and the fees go to the fixed withdrawAddress."
  claims: "bb53bab16053851da76eb94a5f1bceb54d2d2b73e8cbf18999cae78428631965"
related: []
---

## What happens

Synthetic CryptoPunks mints each address's punk for 0.02 ETH: to the address itself by a direct claim, or to anyone who brings that address's ECDSA signature of a fixed message. A holder whose account takes real code can no longer sign that claim; an EIP-7702 delegation keeps working.

## Evidence

- [claimOther](https://etherscan.io/address/0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf#code) mints the signer's punk to the caller only if the ECDSA-recovered address equals the signer; it never asks the signer's account.
- [A signed claim](https://etherscan.io/tx/0x48b1ee8be24e8083d20843f145de1d2e4dce290b45f39b986ee4e70dbb93aef3): one account paid and received the punk of another address that signed.
- [claim](https://etherscan.io/address/0xaf9ce4b327a3b690abea6f78eccbfefffbea9fdf#code) mints the caller's own punk without a signature, and transferFrom lets the owner pass it on.

## Reviewer notes

### Mechanism

claimOther (SyntheticPunks.sol, lines 97-107) requires at least claimPrice (immutable, 0.02 ETH) and verify(_signer, claimMessage, signature), then safe-mints token id uint160(_signer) to msg.sender. verify (lines 402-411) hashes the constant claim message with the eth_sign prefix and compares recoverSigner (ecrecover, line 420) with _signer. No ERC-1271 call exists. Under EIP-8151 the recovery returns nothing for a signer with real code, so claimOther reverts with Invalid signature for it; a delegated account still recovers. Guards on the signed path at block 26,438,999: the price (immutable), the signature, and ALREADY_MINTED for the signer's token id (solmate _mint, line 147). The contract has no owner, pause, window, cap or setter, and is not upgradeable, so the path is open and nobody can change it. Direct path: claim (lines 87-95) safe-mints the caller's own token id for the same price; transferFrom (solmate, lines 69-96) lets the owner move it to the party that would have claimed it. A caller with real code receives the mint only if its code answers onERC721Received (solmate _safeMint, lines 180-189). The ETH held is claim fees that withdraw sends to the immutable withdrawAddress, a contract (a Safe proxy by its code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for signers with code: neither isValidSignature selector is in the code, and verify (lines 402-411) only compares the recovered address.
- Ruled out: a closed path: claimOther has no pause, window, cap or owner gate; claimPrice is immutable at 0.02 ETH; the only per-signer guard is that the signer's token id is not yet minted.
- Ruled out: a rated finding: nobody else holds a signature that the contract checks later; a signature is used in the same call that mints, and the holder can claim directly instead.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: other copies: the dossier lists none; this address holds the minted tokens and the fees.
- Ruled out: a team name: the source has no @author or copyright line naming a team, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
