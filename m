Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737902;
	b=Cw0MayzcK02WnSlHS6VlFJMMO51dTQSi3cxNtzno0Gmrx0cuyzOz6YmaGtoWM00raWn3
	 JyO1X4pj9vS3rXQ5Tbp6KwF08k0jfa/RNtj9zJCBU4FzkSElYlIGUsbSHdZv4lDNg/82z
	 kclnebkZL2XG/mKua298OXdOmQ7iGK80ArWUKIDEyFxvB11qfmmXSAKqI+MvhBcbFJEJ6
	 3+nZqcIOVbYfbv2EN/2xYIKCoo0Ahc06XiO+M2Ucbh8pDm/p9EEsqEYQBYgf0IfMZybjk
	 hzr61P7VwKcH2z0cyB2GRlPPF157D8Cz8rXmBqsKpqmRS3BPJa35DFXAeyhHijP+AgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737902;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NBuc0oay1u6maQG3IUhr2hMfpw1OuijPlWCjX3yNsbA=;
	b=o7XvNM5+yBiEMuKTv+B1RlS56Mln8PA5tSYyyE2Cj/045iEl7X6xms5MzXSBSS4GkOBF
	 DLdzwuxvnBgDnGk7AVs0BysiKUQrwsve5+Z8HjnRYMpCGxosT2l1zCuLrPClMKPbFx/jE
	 7ZETd/KNrdBs6fHlGzdA9Nxh3yyflDFK67RUAZS/Qcbxd/Y0Vr/caYQAVWqge8v36AnzT
	 BmED8I/V4LfnL9Wqo7pan30Js+bjn5Cbfp68sGU/qWcAlFvWHPhqdLc+HKMGW5LJR8nHN
	 mXgldFyD7Eo+wvR+gk3MUfQ+jvJ6OdZOHHZlhnkXjAqb0dGQfQXlhGz208s1zoIw0KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=iyOre2+Z;
	arc=none smtp.remote-ip=95.215.58.174
Received: from mta1.migadu.com (out-174.mta1.migadu.com [95.215.58.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C54606A32F
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 13:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C54606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=iyOre2+Z
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=7M0j8wBM9ypaZ/wYwQcvNME62vQ9wNvrRKbFbHH91gc=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796737899; v=1; x=1797342699;
 b=iyOre2+ZhO/UEPXStxsWtZ5A8w0EKBLYbWhrlPRhvn/VBjG7NfnWwLJxvL3Rk7oi4qE4vM7D
 1Inn9Ee06Vn5fI+/GY8BTowYBmWPWyTh6RABLZn/09goVnnVPFKW9wgvtV7j8jMNgEX5f2j/pxe
 PaY7P14wZKHWOG2c6QSxBUdJN4jJsX48uNo/xOzzTeKzns5rzECV6MX92blt69iBEQCwOV2HXFd
 3pLINQ4DH3Q/760GU69czL0o2nbZ0Zc0/VZNOAVV0YZLukeCakDHwhzENlj+1yF+Ev+IPe6LVtH
 twG7WTCShJQckVHjCdoQxrmjD/4y731uxMNf4FopMeDHA==
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 60932920739067c2;
	Tue, 08 Dec 2026 13:51:38 +0000
X-Mizu-Trace-ID: 60932920739067c2
X-Migadu-Flow: FLOW_OUT
Message-ID: <02af0ade-f3f3-425a-b8cb-5601cba81985@chenxiaosong.com>
Date: Tue, 8 Dec 2026 21:51:31 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] ksmbd: use smaller reply buffers for metadata
 operations
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org, Huiwen He <huiwen.he@linux.dev>,
 sashiko-reviews@lists.linux.dev
References: <20261208070059.3814645-1-huiwen.he@linux.dev>
 <sashiko-outbox-255916@kernel.org>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <sashiko-outbox-255916@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Wow, Sashiko can now send review results by email!

On 12/8/26 15:22, sashiko-bot@kernel.org wrote:
> Sashiko has reviewed this 3-patch series and found no issues.
> 
> -- Sashiko AI review · https://sashiko.dev/#/ 
> patchset/20261208070059.3814645-1-huiwen.he@linux.dev

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

