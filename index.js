import express from 'express';

const app = express();
const port = process.env.PORT || 3000;

app.get('/', (_, res) => {
  console.log(process.env.HELLO_ENVS);
  
  res.send('Hello World FinTechPlus!');
});

app.listen(port, () => {
  console.log(`Server is running on ${port}`);
});