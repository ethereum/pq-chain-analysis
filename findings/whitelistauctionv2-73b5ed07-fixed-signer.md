---
id: whitelistauctionv2-73b5ed07-fixed-signer
format: 2
title: WhitelistAuctionV2 claims stop if its moderator takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the moderator's account takes real code; nothing replaces the key, and buyers cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  name: WhitelistAuctionV2
  code: verified
  code_url: https://etherscan.io/address/0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa7c8a666117435071374eb6cf7cc449f8afb0a3a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the moderator account free of real code, or deploy a new contract with a replaceable moderator; no
  function replaces it here.
evidence_level: source
checks:
- id: contract-src
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  line: 1628
  has: contract WhitelistAuctionV2 is ERC1155, Ownable {
  says: the verified source is the WhitelistAuctionV2 ERC-1155 auction contract
  for:
  - what
- id: moderator-decl
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  line: 1650
  has: address public MODERATOR;
  says: MODERATOR is a stored address with a public getter
  for:
  - what
- id: moderator-ctor
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  line: 1669
  has: MODERATOR = _moderator;
  says: the constructor sets MODERATOR once at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: moderator-slot
  storage: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  slot: '0x8'
  is: '0x0000000000000000000000005ba587a9927d5fac115cc0154045b29cb4df2839'
  says: storage slot 8 holds the moderator address at the block
  for:
  - evidence-2
- id: moderator-value
  call: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: MODERATOR()(address)
  is: '0x5Ba587a9927d5fAC115CC0154045B29CB4Df2839'
  says: MODERATOR() returns the stored moderator at the block
  for:
  - evidence-2
- id: moderator-code
  code: '0x5ba587a9927d5fac115cc0154045b29cb4df2839'
  is: empty
  says: the moderator account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: moderator-nonce
  nonce: '0x5ba587a9927d5fac115cc0154045b29cb4df2839'
  is: 0
  says: the moderator account has never sent a transaction
  for:
  - notes
- id: recover-src
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  lines:
  - 1872
  - 1884
  has: return ecrecover(message, v, r, s);
  says: recoverSigner calls the ecrecover precompile with all gas and no gas argument
  for:
  - evidence-1
  - what
- id: claimwin-buyer
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  line: 1762
  has: require(recoverSigner(messageA, signatureA) == _buyer, 'client_not_signed');
  says: claimWinning also requires the buyer's own ECDSA signature
  for:
  - what
- id: claimwin-sig
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  line: 1763
  has: require(recoverSigner(messageB, signatureB) == MODERATOR, 'moderator_not_signed');
  says: claimWinning requires the recovered moderator signature to equal MODERATOR
  for:
  - evidence-1
  - what
- id: claimprice-sig
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  line: 1809
  has: require(recoverSigner(messageA, signatureA) == MODERATOR, 'worng_sign');
  says: claimPriceReduction requires the recovered signature to equal MODERATOR
  for:
  - evidence-1
  - what
- id: claimwin-mint
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  line: 1781
  has: _mint( address(_buyer), _index, 1, "");
  says: a passing claimWinning mints one ERC-1155 token to the buyer
  for:
  - what
- id: claimprice-mint
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  line: 1825
  has: _mint( address(_buyer), _index, 1, "");
  says: a passing claimPriceReduction mints one ERC-1155 token to the buyer
  for:
  - what
- id: claimwin-sel
  selector: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: claimWinning(uint256,uint256,uint256,address,bytes,bytes)
  says: claimWinning is in the runtime code
  for:
  - evidence-1
  - what
- id: claimprice-sel
  selector: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: claimPriceReduction(uint256,uint256,uint256,address,bytes)
  says: claimPriceReduction is in the runtime code
  for:
  - evidence-1
  - what
- id: moderator-sel
  selector: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: MODERATOR()
  says: the MODERATOR getter is in the runtime code
  for:
  - evidence-1
- id: no-set-moderator
  selector: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: setModerator(address)
  absent: true
  says: no setModerator function in the runtime code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-update-moderator
  selector: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: updateModerator(address)
  absent: true
  says: no updateModerator function in the runtime code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-set-signer
  selector: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: setSigner(address)
  absent: true
  says: no setSigner function in the runtime code
  for:
  - evidence-2
- id: no-upgrade
  selector: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo function in the runtime code
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade2
  selector: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no upgradeToAndCall function in the runtime code
  for:
  - evidence-2
- id: no-proxy
  storage: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so the address is not a proxy
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: owner
  call: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: owner()(address)
  is: '0xa7c8A666117435071374eb6Cf7CC449F8afB0a3A'
  says: owner() returns 0xa7c8A666117435071374eb6Cf7CC449F8afB0a3A at the block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0xa7c8a666117435071374eb6cf7cc449f8afb0a3a'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xa7c8a666117435071374eb6cf7cc449f8afb0a3a'
  is: 73
  says: the owner account has sent 73 transactions, so its key is live
  for:
  - evidence-3
  - what
- id: trader-owner
  call: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: traders(address)(bool)
  args:
  - '0xa7c8a666117435071374eb6cf7cc449f8afb0a3a'
  is: true
  says: the owner is marked as a trader at the block
  for:
  - evidence-3
  - what
- id: open-trader
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  lines:
  - 1689
  - 1694
  has: ) external onlyTrader {
  says: openAuction has the onlyTrader modifier
  for:
  - what
- id: trader-gate
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  lines:
  - 1910
  - 1911
  has: require(traders[msg.sender] == true, "Not trader");
  says: openAuction is limited to addresses marked as traders
  for:
  - what
- id: update-trader-owner
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  line: 1839
  has: function updateTrader(address _trader, bool _approved) external onlyOwner {
  says: updateTrader is restricted to the owner
  for:
  - what
- id: update-trader
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  line: 1840
  has: traders[_trader] = _approved;
  says: updateTrader sets or clears a trader flag
  for:
  - what
- id: nonce-init
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  line: 1656
  has: uint256 private _nonce = 16;
  says: the auction counter _nonce starts at 16
  for:
  - evidence-3
  - what
- id: open-auction
  source: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  file: WhitelistAuctionV2.sol
  line: 1708
  has: _nonce = _nonce + 1;
  says: openAuction increments _nonce before creating an auction
  for:
  - evidence-3
  - what
- id: nonce-slot
  storage: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  slot: '0xa'
  is: 16
  says: storage slot 10 holds _nonce = 16 at the block, so openAuction has not run
  for:
  - evidence-3
  - what
- id: auction-17
  call: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: auctions(uint256)(address,uint256,uint256,uint256,string,address)
  args:
  - 17
  is:
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - 0
  - ''
  - '0x0000000000000000000000000000000000000000'
  says: auctions[17] is empty at the block
  for:
  - evidence-3
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: claimprice-reverts
  call: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: claimPriceReduction(uint256,uint256,uint256,address,bytes)
  args:
  - 17
  - 0
  - 1
  - '0x1111111111111111111111111111111111111111'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: worng_sign
  says: claimPriceReduction with a zero signature reverts worng_sign at the block
  for:
  - what
- id: claimwin-reverts
  call: '0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6'
  fn: claimWinning(uint256,uint256,uint256,address,bytes,bytes)
  args:
  - 17
  - 0
  - 1
  - '0x1111111111111111111111111111111111111111'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: client_not_signed
  says: claimWinning with zero signatures reverts client_not_signed at the block
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 fails recovery for real code unless its code vouches; a 7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-73b5ed07, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WhitelistAuctionV2''s claimWinning and claimPriceReduction recover signatures with ecrecover and
    require MODERATOR, set only in the constructor with no setter, proxy or upgrade; no auction has been opened
    yet and the owner is a live trader. PQ-17 INFORMATIONAL liveness notice, unfixed third-party: buyers send the
    claims and cannot make the moderator vouch; the moderator loses nothing. Refuter agreed; no corrections.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: claimWinning and claimPriceReduction recover with ecrecover and require MODERATOR, set only in the constructor with no setter, proxy or upgrade; no auction exists yet and the owner is a live trader; buyers send the claims and cannot make the moderator vouch; unfixed third-party; $0 held."
  claims: "e460df83b86608565a9edfff1af80a50ef074a1b624b93f5019da70682f182c3"
related: []
---

## What happens

Buyers claim auction NFTs with the moderator's ECDSA signature. The moderator is fixed at deployment; no function replaces it; the owner is a live trader and no auction exists. If its account takes real code, claims revert: recovery fails and buyers cannot make it vouch. EIP-7702 delegations work.

## Evidence

- [claimWinning and claimPriceReduction](https://etherscan.io/address/0x73b5ed07e8e2d58f834ce9d18625279aeb5844d6#code) recover signatures with ecrecover and require the moderator's to equal MODERATOR.
- The moderator [0x5Ba5…2839](https://etherscan.io/address/0x5ba587a9927d5fac115cc0154045b29cb4df2839) has no code at the block; no function changes MODERATOR and the contract has no upgrade path.
- No auction has been opened yet; the owner [0xa7c8…0a3A](https://etherscan.io/address/0xa7c8a666117435071374eb6cf7cc449f8afb0a3a) is a live trader, and the contract holds no ETH.

## Reviewer notes

### Mechanism

WhitelistAuctionV2 (WhitelistAuctionV2.sol 1628-1916) is an ERC-1155 auction contract. The constructor sets MODERATOR (1650, 1669); no other line assigns it. recoverSigner (1872-1884) calls the ecrecover builtin with all gas; splitSignature requires 65 bytes. claimWinning (1730-1784) requires recoverSigner(messageA, signatureA) == _buyer (1762) and recoverSigner(messageB, signatureB) == MODERATOR (1763); claimPriceReduction (1786-1828) requires recoverSigner(messageA, signatureA) == MODERATOR (1809). A passing claim increments a.claimed, marks win_claimed, pays the creator from the buyer (1772-1777, 1817-1822) and mints token _index to _buyer (1781, 1825); no other function calls _mint. openAuction (1689-1719) is onlyTrader (1694, 1910-1911) and increments _nonce from 16 (1656, 1708); slot 10 is 16 and auctions(17) is empty, so no auction has been opened. The owner 0xa7c8...0a3A is a trader and a live EOA (nonce 73), so openAuction can open the path; onlyOwner updateTrader (1839-1841) sets traders. Under EIP-8151 ecrecover returns nothing for real code, so a moderator account with real code makes both claims revert ('moderator_not_signed', 'worng_sign') for buyers. Buyers submit the claim and cannot make the moderator's account vouch; the moderator loses nothing; no function replaces the key and there is no upgrade path: unfixed third-party. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no 0x1626ba7e selector in the runtime code; recoverSigner calls ecrecover directly (1883).
- Ruled out: No setter or upgrade: MODERATOR is assigned once (1669); no setModerator, updateModerator, setSigner, upgradeTo or upgradeToAndCall selector; EIP-1967 implementation slot zero.
- Ruled out: No direct mint: _mint is called only in claimWinning (1781) and claimPriceReduction (1825), both gated on the moderator's signature; _mintBatch is never called.
- Ruled out: No fixed gas: recoverSigner calls the ecrecover builtin with no gas argument (1883); the dossier lists no replays.
- Ruled out: Not PQ-15: the moderator can withhold its signature; the buyer submits it in the same call that claims, and the moderator loses nothing.
- Ruled out: Not closed: _nonce is 16 at slot 10 and auctions(17) is empty, but the owner 0xa7c8...0a3A is a live EOA (nonce 73) and a trader, so openAuction can reopen the path.
- Ruled out: Not covered by the amendment: buyers submit the moderator's signature and cannot make it vouch; the moderator loses nothing (unfixed: third-party). Warming changes only gas, not the empty recovery for real code.
- Ruled out: Value: the contract holds no ETH at the block; value.usd is 0 and whose is null; the dossier's scan and use are empty; no copies or dependents are listed.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
