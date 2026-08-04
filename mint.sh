source .env

cast send 0x78F3d337be0b6A3Bee0a4891f0342456ef4D3099 "createCollectable(string)" '{"name": "Doge#0","description":"A unique dog0","image":"ipfs://bafkreiagjqpemg5dcz2xn6qmy6pesjcc7uipuzlrc6fzpglbaat7t7n5zu","attributes": []}' --rpc-url sepolia --private-key $SEPOLIA_PRIVATE_KEY
