---
id: wordle-81ebdba2-fixed-signer
format: 2
title: Stakers lose Wordle score updates if the game server's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Score updates need the server's ECDSA signature; nothing breaks until that key's account takes real
  code.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  name: Wordle
  code: verified
  code_url: https://etherscan.io/address/0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x29a80d76caca5f3a122430453623ca3101151c64'
value:
  usd: 72
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new contract with a replaceable server signer before the game server's account takes real code.
evidence_level: source
checks:
- id: server-decl
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: contracts/Wordle.sol
  line: 18
  has: address public serverAddress = 0xFB9764a957ddE05Ec16ba3ad6f2F9232794F7f54;
  says: the server key is a stored value initialised at deployment
  for:
  - evidence-1
  - justification
  - what
- id: server-ctor
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: contracts/Wordle.sol
  line: 35
  has: serverAddress = _serverAddress;
  says: the constructor sets the server key from its argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: server-check
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: contracts/Wordle.sol
  line: 121
  has: require(score.toEthSignedMessageHash().recover(serverSig) == serverAddress, "server did not sign this message");
  says: updateScore requires the server's ECDSA signature to recover to the server key
  for:
  - evidence-1
  - justification
  - what
- id: server-value
  call: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  fn: serverAddress()(address)
  is: '0xfb9764a957dde05ec16ba3ad6f2f9232794f7f54'
  says: the server key stored at the block
  for:
  - notes
- id: server-eoa
  code: '0xfb9764a957dde05ec16ba3ad6f2f9232794f7f54'
  is: empty
  bytes: 0
  says: the server key account has no code at the block
  for:
  - notes
- id: server-nonce
  nonce: '0xfb9764a957dde05ec16ba3ad6f2f9232794f7f54'
  is: 21
  says: the server key account has sent 21 transactions
  for:
  - notes
- id: staker-gate
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: contracts/Wordle.sol
  line: 118
  has: require(_deposits[tokenId] == msg.sender, "You have to stake this NFT!");
  says: only the token's depositor may call updateScore
  for:
  - what
- id: deposit
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: contracts/Wordle.sol
  lines:
  - 39
  - 51
  has: function depositTokens(uint256[] calldata tokenIds) external
  says: depositTokens stakes the caller's NFTs in the contract
  for:
  - what
- id: deposit-record
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: contracts/Wordle.sol
  line: 49
  has: _deposits[tokenIds[i]] = msg.sender;
  says: the caller is recorded as the staked token's owner
  for:
  - what
- id: owner-sig
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: contracts/Wordle.sol
  line: 120
  has: require(score.toEthSignedMessageHash().recover(ownerSig) == msg.sender, "you did not sign this message");
  says: the staker's own ECDSA signature must recover to the caller
  for:
  - what
- id: history
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: contracts/Wordle.sol
  line: 132
  has: gameHistories[nftId][7] = scoreSeqTemp % 1_000_000;
  says: updateScore writes the score into the token's game history
  for:
  - what
- id: ecrecover
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature check calls the ecrecover precompile
  for:
  - what
- id: invalid-sig
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 171
  has: return (address(0), RecoverError.InvalidSignature);
  says: no recovered address is treated as an invalid signature
  for:
  - what
- id: throw
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature makes the call revert
  for:
  - what
- id: no-proxy
  storage: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - evidence-3
  - justification
- id: no-upgrade2
  selector: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - evidence-3
- id: no-setter
  selector: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  fn: setServerAddress(address)
  absent: true
  says: the code has no setServerAddress function
  for:
  - action
  - justification
  - what
- id: no-setter2
  selector: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  fn: updateServerAddress(address)
  absent: true
  says: the code has no updateServerAddress function
  for:
  - notes
- id: owner-fns
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: contracts/Wordle.sol
  lines:
  - 202
  - 212
  has: function setSale(bool newState) public onlyOwner
  says: the owner's setters change the sale, price and supply
  for:
  - evidence-3
- id: owner
  call: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  fn: owner()(address)
  is: '0x29a80d76caca5f3a122430453623ca3101151c64'
  says: the owner at the block
  for:
  - notes
- id: mint
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: contracts/Wordle.sol
  line: 195
  has: require(msg.value >= publicCost * _mintAmount, "Not enough eth sent!");
  says: minting takes ETH payment
  for:
  - whose
- id: withdraw
  source: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  file: contracts/Wordle.sol
  lines:
  - 221
  - 223
  has: Address.sendValue(mAddress, balance);
  says: withdraw sends the contract's ETH balance to the fixed team address
  for:
  - whose
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  is: 40000000000000000
  says: the contract holds 0.04 ETH at the block
  for:
  - notes
- id: nft-balance
  call: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  is: 54
  says: the contract holds 54 of its own NFTs
  for:
  - evidence-2
- id: score-369
  call: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  fn: gameHistories(uint256,uint256)(uint256)
  args:
  - 369
  - 1
  is: 1
  says: token 369 has a recorded score
  for:
  - evidence-2
- id: token-369-owner
  call: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  fn: ownerOf(uint256)(address)
  args:
  - 369
  is: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  says: token 369 is held by the contract
  for:
  - notes
- id: sale-active
  call: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  fn: saleIsActive()(bool)
  is: true
  says: the public sale is active at the block
  for:
  - evidence-2
- id: supply
  call: '0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2'
  fn: totalSupply()(uint256)
  is: 565
  says: 565 tokens have been minted
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-81ebdba2, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wordle''s updateScore requires the game server''s ECDSA signature over the staker''s update and compares
    it with serverAddress, set only in the constructor with no setter or upgrade; the staker sends the call and
    the contract holds 54 of its own NFTs plus 0.04 ETH of mint proceeds. PQ-17 INFORMATIONAL liveness notice, unfixed
    third-party: the staker cannot make the server key vouch; the key loses nothing. Refuter agreed; no corrections.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: updateScore requires the game server's ECDSA signature compared with serverAddress, set only in the constructor with no setter or upgrade; the staker sends the call; the contract holds 54 of its NFTs and 0.04 ETH of mint proceeds; unfixed third-party."
  claims: "57b5f30044539b4f799e9d40d05b50f5956e0540d754d51ffddf2a768f0d5075"
related: []
---

## What happens

A staker stakes an NFT here and records a score with its own and the game server's ECDSA signatures. The server key is fixed at deployment and cannot be replaced; the staker sends the call, so the server does not vouch. If the server's account takes real code, score updates fail for stakers.

## Evidence

- The [verified source](https://etherscan.io/address/0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2#code) sets the server key in the constructor and updateScore requires `recover(serverSig) == serverAddress`.
- The [contract](https://etherscan.io/address/0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2) holds 54 of its own NFTs, token 369 has a recorded score, and the sale is active.
- The [contract](https://etherscan.io/address/0x81ebdba2b94b884c2a60ffbd03eb945a8619d2b2) is not a proxy and has no upgrade function; the owner's setters change the sale, price and supply, not the server key.

## Reviewer notes

### Mechanism

updateScore (contracts/Wordle.sol, lines 116-143) requires msg.sender to be the token's depositor (line 118), recovers ownerSig to msg.sender (line 120) and serverSig to serverAddress (line 121) with OpenZeppelin ECDSA.recover over score.toEthSignedMessageHash(), then writes gameHistories from score (lines 123-142). serverAddress is declared at line 18 and assigned in the constructor at line 35; no function writes it again. Under EIP-8151 ecrecover returns address(0) once the recovered account has real code; OpenZeppelin ECDSA.tryRecover turns that into InvalidSignature and recover reverts (ECDSA.sol lines 169-171, 27), so updateScore fails for every staker. The amended vouch needs the signer's own code to run in the transaction, but the staker sends the call (line 118), so the server's account does not vouch. The key has no setter, the contract is not a proxy and has no upgrade function, so only a new deployment replaces it. The staker's own signature (line 120) is checked against the sender, whose account can vouch in its own transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: updateScore only calls ECDSA.recover on the owner and server signatures (lines 120-121); a signer with code is never asked through another interface.
- Ruled out: Not a fixed-gas check: ECDSA.recover is an internal call and forwards all gas; no call to the precompile with a fixed amount.
- Ruled out: Not a signature checked after another party acted on it: the server's signature is checked in the same call that writes the score, and the server can withhold its signature without migrating.
- Ruled out: Not the staker's own signature: line 120 compares with msg.sender, the sender, whose account can vouch in its own transaction.
- Ruled out: The server key 0xfb9764a957dde05ec16ba3ad6f2f9232794f7f54 has no code and nonce 21 at the block: an EOA that signs today. The dossier holds no replay for this contract.
- Ruled out: State at the block: totalSupply 565, saleIsActive true, balanceOf(contract) 54, gameHistories(369,1) = 1 and five other tokens held by the contract have nonzero histories; owner 0x29a80d76caca5f3a122430453623ca3101151c64 has no code and nonce 17.
- Ruled out: Value: mint (line 194) is the only payable function, so the 0.04 ETH held is sale proceeds; withdraw (line 223) sends the balance to mAddress; 0 priced tokens; the 54 NFTs held are not in the priced token list.
- Ruled out: The verified source mentions serverAddress only at lines 18, 35 and 121, and no other function writes gameHistories (lines 132, 135 and 138 are all in updateScore).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
