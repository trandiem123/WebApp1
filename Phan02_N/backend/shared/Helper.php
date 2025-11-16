<?php
class Helper
{
    public static function slugify($text)
    {
        $text = mb_strtolower($text, 'UTF-8');

        // Bỏ dấu tiếng Việt
        $text = preg_replace(
            [
                '/[áàảãạăắằẳẵặâấầẩẫậ]/u',
                '/[éèẻẽẹêếềểễệ]/u',
                '/[iíìỉĩị]/u',
                '/[óòỏõọôốồổỗộơớờởỡợ]/u',
                '/[úùủũụưứừửữự]/u',
                '/[ýỳỷỹỵ]/u',
                '/[đ]/u'
            ],
            [
                'a',
                'e',
                'i',
                'o',
                'u',
                'y',
                'd'
            ],
            $text
        );

        // Loại ký tự không hợp lệ
        $text = preg_replace('/[^a-z0-9]+/u', '-', $text);
        $text = trim($text, '-');

        return $text;
    }
}
