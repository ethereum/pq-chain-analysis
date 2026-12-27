---
id: erc1155tokenswap-218f856f-fixed-signer
format: 2
title: Queen card claims stop if the fixed signer moves to real code
status: confirmed
severity: CRITICAL
justification: Claims need one key written in the code. If it takes real code, the remaining queen cards stay locked.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  name: ERC1155TokenSwap
  code: verified
  code_url: https://etherscan.io/address/0x218f856f0f726c37db4cec782a7f77d2bd28fc9d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the signer's account free of real code while queen cards remain to be claimed; the key is a constant
  in the code.
evidence_level: source
checks:
- id: recover
  source: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 59
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 60
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery reverts
  for:
  - justification
  - what
- id: match
  source: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  file: /cybourgeoisie/project/1/0x218F856F0f726C37Db4cec782A7f77D2bd28fC9d/contracts/ERC1155TokenSwap.sol
  line: 249
  has: require(signer == 0x4677292428fDb620609eBD00f4eA2dAf8a5Fc572
  says: queensGambit requires the recovered address to equal a constant written in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: voucher
  source: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  file: /cybourgeoisie/project/1/0x218F856F0f726C37Db4cec782A7f77D2bd28fC9d/contracts/ERC1155TokenSwap.sol
  lines:
  - 242
  - 247
  has: msg.sender,
  says: the signed message names the caller, so the claimant sends the call
  for:
  - what
  - whose
- id: send
  source: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  file: /cybourgeoisie/project/1/0x218F856F0f726C37Db4cec782A7f77D2bd28fC9d/contracts/ERC1155TokenSwap.sol
  lines:
  - 269
  - 273
  has: toERC1155.safeTransferFrom(address(this), msg.sender, toWQueenERC1155Id, 1, "");
  says: a passing claim sends one queen card to the caller
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: swap-out
  source: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  file: /cybourgeoisie/project/1/0x218F856F0f726C37Db4cec782A7f77D2bd28fC9d/contracts/ERC1155TokenSwap.sol
  line: 189
  has: toERC1155.safeBatchTransferFrom(address(this), msg.sender, ids, amounts, "");
  says: the other transfer out of the contract, in swap, sends only the listed card ids
  for:
  - justification
  - what
- id: swap-ids
  source: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  file: /cybourgeoisie/project/1/0x218F856F0f726C37Db4cec782A7f77D2bd28fC9d/contracts/ERC1155TokenSwap.sol
  lines:
  - 111
  - 113
  has: ids[idx] = toERC1155Ids[idx];
  says: swap takes its card ids from the list toERC1155Ids
  for:
  - justification
  - what
- id: sum
  source: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  file: /cybourgeoisie/project/1/0x218F856F0f726C37Db4cec782A7f77D2bd28fC9d/contracts/ERC1155TokenSwap.sol
  lines:
  - 85
  - 87
  has: sum = sum.add(toERC1155.balanceOf(_addr, toERC1155Ids[idx]));
  says: getSumOfTokens adds an address's balances over that same list
  for:
  - justification
  - what
- id: cards
  call: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  fn: toERC1155()(address)
  args: []
  is: '0x5e30b1d6f920364c847512e2528efdadf72a97a9'
  says: the card contract the queens belong to
  for:
  - evidence-2
  - what
- id: white-id
  call: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  fn: toWQueenERC1155Id()(uint256)
  args: []
  is: '9297472344724926092841919778025655237517835814992492894761274132412441296996'
  says: the id of the white queen card
  for:
  - evidence-2
  - justification
  - what
- id: black-id
  call: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  fn: toBQueenERC1155Id()(uint256)
  args: []
  is: '9297472344724926092841919778025655237517835814992492894761274133511952924772'
  says: the id of the black queen card
  for:
  - evidence-2
- id: white-left
  call: '0x5e30b1d6f920364c847512e2528efdadf72a97a9'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  - '9297472344724926092841919778025655237517835814992492894761274132412441296996'
  is: '54'
  says: the contract holds 54 white queens at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: black-left
  call: '0x5e30b1d6f920364c847512e2528efdadf72a97a9'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  - '9297472344724926092841919778025655237517835814992492894761274133511952924772'
  is: '0'
  says: the contract holds no black queen at the block
  for:
  - evidence-2
- id: holder-white
  call: '0x5e30b1d6f920364c847512e2528efdadf72a97a9'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3665e13ec88d60a490eb8b34acab4a52d46ec8c2'
  - '9297472344724926092841919778025655237517835814992492894761274132412441296996'
  is: '2'
  says: another address holds 2 white queens
  for:
  - justification
  - what
- id: holder-sum
  call: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  fn: getSumOfTokens(address)(uint256)
  args:
  - '0x3665e13ec88d60a490eb8b34acab4a52d46ec8c2'
  is: '0'
  says: the swap list counts none of that address's queens, so the white queen is not in the list
  for:
  - justification
  - what
- id: hearts
  call: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  fn: totalSupply()(uint256)
  args: []
  is: '10'
  says: ten heart tokens exist
  for:
  - notes
- id: heart-mint
  source: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  file: /cybourgeoisie/project/1/0x218F856F0f726C37Db4cec782A7f77D2bd28fC9d/contracts/ERC1155TokenSwap.sol
  line: 277
  has: _safeMint(msg.sender, getAndIncrementNextHeartTokenId());
  says: hearts are minted in queensGambit, after the signature check
  for:
  - notes
- id: signer-eoa
  code: '0x4677292428fdb620609ebd00f4ea2daf8a5fc572'
  is: empty
  says: the trusted account has no code at the block
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x218f856f0f726c37db4cec782a7f77d2bd28fc9d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-218f856f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: ERC1155TokenSwap: queen cards are claimed with vouchers of a key fixed in the code, and claimants
    submit them. PQ-17 INFORMATIONAL, funds-locked, unfixed third-party (owner''s 2026-12-19 ruling): 54 cards leave
    only by such a claim. The path is live. Refuter agreed.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: ERC1155TokenSwap: queen cards are claimed with vouchers of a key fixed in the code, and claimants submit them. PQ-17 INFORMATIONAL, funds-locked,"
  claims: "6aeae1ebc7599206ff693ba78ea0a3196ec0567725fddc5d777a7a82f9db91df"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "46512fe319dfc71988144a359661ab40a4eaf59eb4687bcbc4d2aaf7ff8ec37d"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and header facts re-ran ok, no other card covers this issue; the signer is a literal in the code and the contract has no owner: CRITICAL by R3/R4."
  claims: "46512fe319dfc71988144a359661ab40a4eaf59eb4687bcbc4d2aaf7ff8ec37d"
related: []
---

## What happens

A caller claims a queen card with a voucher signed by one key fixed in the code. If that account takes real code, claims fail and claimants cannot make it vouch; an EIP-7702 delegation keeps working. The 54 white queens held here would stay locked: swaps do not give them out.

## Evidence

- [queensGambit](https://etherscan.io/address/0x218f856f0f726c37db4cec782a7f77d2bd28fc9d#code) requires the ECDSA-recovered address to equal a constant, then sends the caller one queen card.
- The [card contract](https://etherscan.io/address/0x5e30b1d6f920364c847512e2528efdadf72a97a9) shows 54 white queens and no black queens held here.

## Reviewer notes

### Mechanism

queensGambit (ERC1155TokenSwap.sol, lines 224-279) hashes the caller and a nonce, recovers the signer with OpenZeppelin ECDSA (which reverts on an empty recovery) and requires the constant 0x4677...c572 (line 249). It then sends one white or black queen to the caller and mints a heart if the caller holds a king. The path is live: it has no pause, deadline or owner gate, and needs only a queen in stock and an unused nonce. The stock is 54 white and 0 black; a claim that draws black reverts for want of stock and can be sent again later. Ten hearts exist, minted on this path. The other way out is swap (lines 171-190), which sends the ids of toERC1155Ids; the white queen is not one of them, since an address with 2 white queens has getSumOfTokens 0. The contract is not a proxy and has no owner. Under EIP-8151 a signer account with real code makes the recovery empty, so each claim reverts. Under the amended text the key's own code could vouch, but it must run first in the claimant's transaction, and the claimant loses, not the signer: not covered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither isValidSignature selector is in the bytecode and queensGambit has no other branch.
- Ruled out: a function that replaces the key: it is a literal at line 249, the contract has no owner and is not a proxy.
- Ruled out: another exit for the queens: the transfers out are lines 189, 270 and 272; line 189 does not cover the white queen.
- Ruled out: a closed path: 54 white queens remain and no date or switch ends the claims.
- Ruled out: a signature relied on earlier and checked later: the voucher is checked in the call that uses it, and the code shows no payment for it. How many unused vouchers exist is not known.
- Ruled out: who holds the signer key: not established; the account has no code at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
