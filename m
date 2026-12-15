Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374431;
	b=BFgH3nNER9T+G6U/hzzk1B6kNcqnZnJX9g3ygKrgyxD/K3U8Et0/5VtOajIsZbzZyFZs
	 injB3yJAuti1Dbv8w0+pyEp44UvmrSd9acp9/wmjXpN+CQjMeY/FMBCy3Dmp1a9B8h6WE
	 876fs+HV5VjnijSDF66qFq+BVEAfgZenpqquUALcuMTYlP/wcBannjsZy2qdnoB5gtjm+
	 toQD4HrcP9GLcLUEgGeZuUHzNZybMm82ITjkxk/t3fRvrAPdOIhIbjtkT9a/7ijF8kDM4
	 xBcrt68E0qUJs7pupO9yNHKcdZtfbhwFnd3Cz9q+QJkJQFxlhcCGcZaCocqWolfq/NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=p7zXo2sHmmQtazE9y6RfUaZjue081ND35+1SHPtHZ3M=;
	b=oUfbJloc2NjieorVkQblBquD6zPFDw0FEPTGPXTXpRorQoNOplnbzsVQoNGi825pPnPY
	 ExwqXgAM8MJvLM3P9IP0vIrrofbu6QCygkRimBVqNPrNUXhn/a3gzJc25B7EfzGLTfhLn
	 Qm5B5cCyn338AtROumvKGNRTxIhvV48hWz1OE4JYVJac7tUiuSqaxxxRWrRi2NqfRnEPu
	 jOOOLYVZaN365dqTtiq6qVm805EgHH93YHvGPwyfGcHrIYeFyZdwAnPpRX7dUVTpB66Kq
	 DYHunCWmlOFxrSOUVz/KRbJ8pl1knNb5MvcdlPA/uQCQ64X6pF5xeEZWNyK09XqL7fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUJFWHvo;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D423D606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D423D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUJFWHvo
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso1045133f8f.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374429; x=1797979229; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p7zXo2sHmmQtazE9y6RfUaZjue081ND35+1SHPtHZ3M=;
        b=xUJFWHvoV8NjMqFrpDNYYL/JcN4wuEePeSdPQ7ly05GVwjrem/rqH2yETqc0mJBZhi
         LCVZiTRKJLP8hgkI9+gY43ct5VqYVuEj4VoxQZU6laBSf2gicpJaR71Bdo3L0Wa7ieo9
         APmFRRR9ae7WCKrfdf7SgDnwD4paOSGgEgR/CPaXPclFI26CajMcrrA0NgcAHAceSC5e
         /lRBrTE8SbksfiPVKtVre6x/iHF6yP8BqgfqlxiykfFAiVq+dHi6RPCLgLY/IZwlUkE8
         BjjcxxoMQTYSyhYYJffAGwamPiLENKIS5eI6R49mrp1PzCO6toQmp2qKbN4zk7spfitI
         xk4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374429; x=1797979229;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7zXo2sHmmQtazE9y6RfUaZjue081ND35+1SHPtHZ3M=;
        b=LmgN3iioUBIut92hQNjcHrjyLagwqNDW7mwiqqjWtNfYqIJsceIg1nNrhl5fhnv2k3
         J94hwhEuRt7G98A8U/1SdAxDCblClAtUcFROBynGZCYTguQzuRPLF33KE4JZTNynsJl6
         jqq5swVEqj5+NFUR1xloPszxehyAvGXFKNWxZgReQg/jm83Zwe/TOSRa45CZEV3fw9na
         I1EVpjZmUbB3TVDJPyu7Ov6quyMDlgaFae+mf8m1dpMN8FBP2DDojIzCioi/ZCCqVVfy
         BYvgpuchd8DeGPwIfyqb81ndtOq7IDgHW/lOQqykZqiq3xL3NCn7Iob18Vv6244qvpW/
         ZjXg==
X-Gm-Message-State: AB4q+uEA44GK3W5S0xuLdRTEqlwlvAjVng1DqDVjyXyNMat6PJH7kCcG
	SnQN5vubJOhX9Y9jB2C9PGdEW0O7fB/0w6OhrcdxNuN/BrCLc/rSCnmCq+aRI3hi
X-Gm-Gg: AZFdTZe4J52/f2GfSjksmgy34N5RD2LFcVZhi3wa6XtyQSYqWDvUYo/oRba5arNZBUl
	BQrZDuM39w9s/tOcEx88tN8Fr2ItjMDcbhtYA35KvC9Qk9bbJvIPlZwgmUVoYUx5teF1l/tm6J6
	/iyoIXL25GiX8ZA133iFngPRxn+MqvH6q6CJvayRfqoLUHccAHV1rtHf+EHMdcyoYulGMNjxP7O
	bk65cVd2uvDHhX+MvQIZz27C/Zlg6SJUb6/SNrBpDJzktgWJiYix3706Ea+5MMMfY7PFMImxO/a
	XwcHpBxTwWJy52JmB4fD+d8J+eZtuVvN/nSHtzgglay9infHB+ThRui0LIS4X8KvwDYaCbtjQYT
	+6le6uJhT8sxCN1X3DCTG6TUVrGgs2vncrQLv3TsagPOzjtPaW3AhOpq+Ip9DvQ331xOsWhalFI
	xC0EreN5v31nc6j5vsnKJDzJ/h1jh2T510MZZHgfb6jg1mRnXI58IwWtR97dhEixVq5uD9nLXS0
	qxMBdqiMYvINy80rhkYNZ4SULQoJh2+/yTj/fQLJOlsTLSvEkYY1G476eqbcO/TaqsZj+L66iTT
	OHTIFY6uVXYFjhxQ7r2L5lFNuI4=
X-Received: by 2002:a05:6000:4519:10b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4ea7f2948ebmr363030f8f.42.1797374429236;
        Tue, 15 Dec 2026 14:40:29 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm1303770f8f.10.2026.12.15.14.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:28 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 20/25] wifi: brcmax: add TX power control
Date: Tue, 15 Dec 2026 23:40:28 +0100
Message-ID: <20261215224028.182489-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266743@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-21-wafgo01@gmail.com> <sashiko-outbox-266743@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed in v2:

- brcmax_tbl_write_stalled() is gone, brcmax_tbl_write() does the same.
- a * 128 instead of a << 7 in brcmax_estpwr().

Not changed:

- brcmax_low_rate_adc() still clears STALL_FORCE. I tried the restore:
  the idle TSSI then reads 0 on both slices and the TX power loop goes
  to full power. The vendor driver clears it too, so I keep that and
  added a comment.

Wadim
