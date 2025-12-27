import React, { useState } from "react";

function PraktikTailwind() {
const [count, setCount] = useState(0);
const [text, setText] = useState("");
return (
<div className="min-h-screen bg-gray-100 flex flex-col items-center justifycenter font-sans">
<h1 className="text-3xl font-bold text-blue-600 mb-6">
🚀 Praktik Tailwind CSS di React
</h1>
{/* Counter */}
<div className="bg-white p-6 rounded-2xl shadow-md w-80 text-center mb-6">
<h2 className="text-xl font-semibold mb-3 text-gray-700">
Counter: {count}
</h2>
<div className="space-x-3">
<button
className="px-4 py-2 bg-blue-500 text-white rounded hover:bg-blue600"
onClick={() => setCount(count + 1)}
>
Tambah
</button>
<button
className="px-4 py-2 bg-red-500 text-white rounded hover:bg-red-600"
onClick={() => setCount(count - 1)}
>
Kurangi
</button>
</div>
</div>
{/* Input */}
<div className="bg-white p-6 rounded-2xl shadow-md w-80 text-center">
<h2 className="text-lg font-semibold mb-3 text-gray-700">
Form Input Sederhana
</h2>
<input
type="text"
value={text}
onChange={(e) => setText(e.target.value)}
placeholder="Ketik sesuatu..."
className="w-full p-2 border border-gray-300 rounded mb-3
focus:outline-none focus:ring-2 focus:ring-blue-400"
/>
<p className="text-gray-700">
Hasil Input: <span className="font-medium text-blue-600">{text}</span>
</p>
</div>
</div>
);
}
export default PraktikTailwind;