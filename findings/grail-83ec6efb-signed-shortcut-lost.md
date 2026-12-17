---
id: grail-83ec6efb-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose the signed relay path
status: confirmed
severity: INFORMATIONAL
justification: The relay trusts ecrecover alone; the same acts stay open by direct call, so real code costs a holder
  only the relay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  name: Grail
  project: grailers
  code: verified
  code_url: https://etherscan.io/address/0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfab53d613451b5371487a3b511df0d2ac2682f56'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Tell holders that an account that takes real code can no longer relay signed calls; it keeps transfers and
  approvals by direct call.
evidence_level: source
checks:
- id: relay
  source: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relayed call runs only when the user's signature verifies
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS );
  says: the relay compares ecrecover's result with the user named in the call; no ERC-1271 branch exists on this
    path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: runas
  source: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 64
  has: (bool success, bytes memory returnData) = address(this).call( abi.encodePacked(functionSignature, userAddress)
    );
  says: after the signature verifies, the relay runs the named function on this contract with the user's address
    appended
  for:
  - evidence-1
  - what
- id: caller
  source: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: the appended address is read only inside the relay; any direct call is read as its own msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  source: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: a transfer is allowed to the caller that owns or is approved for the token, with no signature, so a holder's
    own account can always call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 135
  - 140
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: an approval for all is set by the calling account itself, with no signature
  for:
  - action
  - justification
- id: erc1271
  selector: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the deployed code holds no ERC-1271 signature check, so a holder with code is never asked for a signature
    that way
  for:
  - notes
- id: erc1271-shape
  bytecode: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  has: 630b135d3f60e11b
  absent: true
  says: no compiled selector computation of the ERC-1271 selector is in the runtime code either
  for:
  - notes
- id: code
  code: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  is: contract
  bytes: 23345
  says: the address runs the verified contract itself, no proxy and no delegation
  for:
  - notes
- id: supply
  call: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  fn: totalSupply()(uint256)
  is: 269
  says: 269 tokens exist at the block
  for:
  - what
- id: cap
  call: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  fn: maxSupply()(uint256)
  is: 269
  says: the cap is 269, so the full supply is minted
  for:
  - what
- id: flag
  call: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  fn: salePublicIsActive()(bool)
  is: true
  says: the sale flag is still on at the block even though the supply is minted out
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  is: 0
  says: the address holds no ETH at the block, matching the card's $0
  for:
  - notes
- id: team
  source: '0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135'
  file: contracts/Grail.sol
  line: 47
  has: baseTokenURI = "https://grailers.com/api/grail/1/meta/";
  says: the contract's own metadata points at grailers.com
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-83ec6efb-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Grail (verified source): the relayed meta-transaction path is a PQ-19 migration notice — a holder
    whose account takes real code loses the gasless relay (ecrecover is compared with the user named in the call,
    NativeMetaTransaction.sol 96-104, no ERC-1271 branch in either overload — the second refuter confirmed the canonical
    (bytes32,bytes) overload is absent too) but keeps every transfer and approval by direct call (transferFrom,
    ERC721.sol 152-158), so nothing locks. State at the block: all 269 tokens are minted (262 public, 7 reserved)
    while salePublicIsActive() is still true; the mint is not closed for good because the owner''s setSupply can
    raise the cap — stated. The card claims relay capability, not relay usage: no log read ran, so whether executeMetaTransaction
    has ever executed is unestablished (the 13 transactions in 90 days are the tool''s own read of calls to the
    address, function unknown). project grailers rests only on the verified source line naming grailers.com (the
    metadata URI, Grail.sol line 47); no explorer label was known, so none was added. Refuters: both agreed with
    no objections (the first on 13 checks including the absent ERC-1271 overloads; the second closing the same gap
    and re-running the relay, direct-path and totalSupply reads); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() (NativeMetaTransaction.sol:96-104) compares only ecrecover to the named user; no 1271 selector in 23,345 bytes; direct transfer/approve (ERC721.sol:158,135) need no signature; path open."
  claims: "02959b0a6d2d728ce9e51aa0c9bef018637eb69ebd9aa329b43c34d8adeb2081"
related: []
---

## What happens

A holder signs, a relayer submits it, and the contract checks the signature and runs the function as the holder. A holder whose account takes real code loses this relayed path; a direct call from the holder still works, and an EIP-7702 delegation still recovers. All 269 tokens are minted.

## Evidence

- [executeMetaTransaction in the verified source](https://etherscan.io/address/0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135#code) requires ecrecover's result to equal the user named in the call, then runs that call on the contract itself.
- A direct call needs no signature: the [token code](https://etherscan.io/address/0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135#code) allows a transfer to the caller that owns or is approved for the token.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-66) takes the user's address, a function and its signature, and requires verify() (lines 96-104): the signer ecrecover recovers must equal the user named in the call; there is no ERC-1271 branch. It then calls the function on this contract with the user's address appended to the calldata; _msgSender() (ERC721Tradable.sol, lines 49-56; ContentMixin.sol, lines 11-23) reads that appended address only when msg.sender is the contract itself, and reads msg.sender for every direct call. The functions a holder relays (transferFrom, safeTransferFrom, approve, setApprovalForAll) allow exactly that caller (ERC721.sol, line 158). At block 26,438,999 all 269 tokens are minted (262 public, 7 reserved) while the sale flag is still true, and the address runs this verified code itself (23,345 bytes, no proxy or delegation).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify() compares ecrecover's result with the named user only (lines 96-104), and neither ERC-1271 selector nor its compiled shift form is in the deployed code.
- Ruled out: a proxy or a delegation running other code here: the address holds 23,345 bytes of contract code and no delegation indicator.
- Ruled out: a failure before anyone migrates: the recovery is the plain Solidity ecrecover (lines 99-104), which forwards all its gas, so no fixed precompile gas amount exists and nothing fails until a signer's account takes real code.
- Ruled out: a closed path: the mint is full (269 of 269) but setSupply (owner-only, Grail.sol lines 154-158) can raise the cap, and transfers and approvals never close, so the relay's paths stay open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
