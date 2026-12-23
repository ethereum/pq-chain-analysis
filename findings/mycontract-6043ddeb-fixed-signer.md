---
id: mycontract-6043ddeb-fixed-signer
format: 2
title: Baby Supe minting stops if its fixed signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The fixed signer has no replacement here and buyers cannot make it vouch, so minting stops if it
  takes real code.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  name: MyContract
  code: verified
  code_url: https://etherscan.io/address/0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e14b52bca3b9d4c82174113089682fd6c5a53ba'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new contract with a new signer key and move minting there before the signer's account takes real
  code.
evidence_level: source
checks:
- id: signer-const
  source: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  file: MyContract.sol
  line: 1695
  has: address private constant _signerAddress = 0xe45539fE76E31DF9D126f6Aa59B8d24267394524;
  says: the trusted signer is a constant address fixed in the contract's code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-push
  bytecode: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  has: 73e45539fe76e31df9d126f6aa59b8d24267394524
  says: the signer address is embedded in the runtime code as a PUSH20 constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match-signer
  source: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  file: MyContract.sol
  lines:
  - 1823
  - 1825
  has: return _signerAddress == hash.toEthSignedMessageHash().recover(signature);
  says: the recovered ECDSA address is compared with the fixed signer
  for:
  - evidence-1
  - justification
  - what
- id: mint-require
  source: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  file: MyContract.sol
  line: 1769
  has: require(_matchSigner(hash, signature), "Please mint through website");
  says: mintBatch reverts unless the signature check passes
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: ecdsa-recover
  source: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  file: MyContract.sol
  lines:
  - 279
  - 282
  has: (address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error); return recovered;
  says: ECDSA.recover reverts when tryRecover reports an error
  for:
  - what
- id: ecdsa-ecrecover
  source: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  file: MyContract.sol
  lines:
  - 346
  - 349
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: ecrecover returning nothing yields an error rather than an address
  for:
  - what
- id: ecdsa-revert
  source: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  file: MyContract.sol
  line: 202
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts with this message when ecrecover returns nothing
  for:
  - what
- id: mint-mod
  source: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  file: MyContract.sol
  lines:
  - 1745
  - 1752
  has: ) external payable nonReentrant callerIsUser {
  says: mintBatch is payable, nonReentrant and carries the callerIsUser modifier
  for:
  - justification
  - what
- id: mint-caller
  source: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  file: MyContract.sol
  line: 1886
  has: require(tx.origin == msg.sender, "The caller is another contract");
  says: the mint call must come directly from the sender's own account
  for:
  - justification
  - what
- id: hash-buyer
  source: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  file: MyContract.sol
  line: 1788
  has: _hashTransaction(msg.sender, number, nonce, typeId, nftIds) == hash && !_usedNonces[nonce],
  says: the signed hash is bound to the buyer's address and covers the mint
  for:
  - evidence-2
  - justification
  - what
- id: hash-src
  source: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  file: MyContract.sol
  lines:
  - 1835
  - 1837
  has: return keccak256( abi.encodePacked(sender, amount, nonce, address(this), typeId, nftIds) );
  says: the signed hash encodes the buyer, amount, nonce, this contract, type and token ids
  for:
  - evidence-2
  - what
- id: enabled
  call: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  fn: isMintEnabled()(bool)
  is: true
  says: minting is enabled at the block
  for:
  - evidence-3
- id: supply
  call: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  fn: totalSupply()(uint256)
  is: 118
  says: 118 tokens are minted at the block
  for:
  - evidence-3
- id: max-supply
  call: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  fn: maxSupply()(uint256)
  is: 275
  says: the collection cap is 275 tokens
  for:
  - evidence-3
- id: signer-code
  code: '0xe45539fe76e31df9d126f6aa59b8d24267394524'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
- id: other-sig
  call: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  fn: mintBatch(uint256,string,bytes32,bytes,uint256[],uint256)
  args:
  - 1
  - n1
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c'
  - - 1
  - 3
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: Please mint through website
  says: a valid signature from another account is rejected with this revert
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-upgrade
  selector: '0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo selector
  for:
  - action
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6043ddeb, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice with unfixed: third-party: Baby Supe''s mintBatch checks
    the operator''s ECDSA voucher for a buyer against a constant signer 0xe45539fe fixed in the code; if that signer''s
    account takes real code, ECDSA.recover reverts and minting stops. Buyers send the call themselves and cannot
    make the signer vouch; no setter or upgrade replaces the signer. Live at the block (minting enabled, 118 of
    275 minted, signer EOA nonce 201). Author and refuter agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the signer is a constant embedded in the code with no setter or upgrade; mintBatch recovers the buyer-bound voucher and reverts on an empty recovery; minting is enabled and 118 of 275 minted; buyers send the call and cannot make the signer vouch, so unfixed third-party fits; no other card covers this contract."
  claims: "2986e3d2cd23f598397d1f5a3515c288d7aaa8438cb9c399beb5d60d05eb34c7"
related: []
---

## What happens

Baby Supe's mint checks the operator's ECDSA voucher for a buyer against a signer fixed in its code. If that signer takes real code, recovery returns nothing and minting reverts; EIP-7702 delegations still work. Buyers lose minting; they send the call themselves and cannot make the signer vouch.

## Evidence

- [The contract](https://etherscan.io/address/0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c#code) fixes one signer address as a constant and checks mint signatures against it with ECDSA.
- [mintBatch](https://etherscan.io/address/0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c#code) rejects a valid signature from another account and reverts; the signed hash includes the buyer's address.
- [Mint state](https://etherscan.io/address/0x6043ddeb600a6aa0a432f6168ce6b8297bb5ee6c#code): minting is enabled, 118 of 275 tokens are minted, and the signer account has no code.

## Reviewer notes

### Mechanism

mintBatch (MyContract.sol 1745-1819) is payable, nonReentrant and callerIsUser (tx.origin == msg.sender, line 1886). It requires isMintEnabled and reEntrancyMutex false, checks the per-wallet cap and supply, then requires _matchSigner(hash, signature) (line 1769). _matchSigner (1823-1825) returns _signerAddress == hash.toEthSignedMessageHash().recover(signature); _signerAddress is the constant 0xe45539fE76E31DF9D126f6Aa59B8d24267394524 (line 1695), embedded in the runtime code. ECDSA.recover (279-282) calls tryRecover, which calls ecrecover (346) and returns InvalidSignature when it yields address(0) (347-349); recover then reverts "ECDSA: invalid signature" (202). Under the amended EIP-8151 ecrecover returns nothing for an account with real code unless its own code vouched earlier in the transaction; an EIP-7702 delegation still recovers. The hash at line 1788 covers msg.sender (1835-1837); the buyer sends the transaction (callerIsUser), so the signer's code cannot run first to vouch. The signer is a constant with no setter and the contract has no DELEGATECALL or upgrade path, so only a new deployment replaces it. At the block isMintEnabled is true, totalSupply 118 of maxSupply 275, and the signer account has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: _matchSigner only calls ECDSA.recover; the contract has no isValidSignature selector (checks match-signer, no-1271).
- Ruled out: A setter or upgrade: _signerAddress is a Solidity constant (check signer-const) embedded in the runtime code (check signer-push); there is no upgradeTo selector (check no-upgrade), the tool reads not a proxy and not upgradeable, and the owner functions change only mint settings, base URI and royalties.
- Ruled out: A fixed gas amount: _matchSigner reaches ecrecover through ECDSA.recover, which forwards the remaining gas; no gas amount is set.
- Ruled out: A signer with real code at the block: the signer account has no code at block 26,438,999 (check signer-code), so minting works today.
- Ruled out: A dead path at the block: isMintEnabled is true and totalSupply is 118 of maxSupply 275 (checks enabled, supply, max-supply).
- Ruled out: Another sender: callerIsUser requires tx.origin == msg.sender (check mint-caller) and the signed hash covers msg.sender (check hash-buyer), so the buyer sends the transaction and the signer's account cannot run first to vouch.
- Ruled out: Copies: the dossier records one copy, this address, and no others; the card is about this address alone.
- Ruled out: Value: the tool reads 0 ETH and no priced tokens at this address at the block; the mint forwards msg.value to the owner in the same call (MyContract.sol line 1813).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
