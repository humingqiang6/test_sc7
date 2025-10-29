using UnityEngine;

public class ForwardMover_12345 : MonoBehaviour
{
    public float speed = 5.0f;

    void Update()
    {
        // Move the object forward along its local Z-axis
        transform.Translate(Vector3.forward * speed * Time.deltaTime);
    }
}